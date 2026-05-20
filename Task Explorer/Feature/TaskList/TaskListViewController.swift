//
//  TaskListViewController.swift
//  Task Explorer
//
//  Created by Naufal Hilmi on 20/05/26.
//

import UIKit

final class TaskListViewController: UIViewController {

    private let viewModel: TaskListViewModel

    var onTapTask: ((Task) -> Void)?
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Task List"
        label.font = UIFont.poppins(.bold, size: 32)
        label.textColor = .black

        return label
    }()

    private let tableView: UITableView = {
        let table = UITableView()
        table.backgroundColor = .clear
        table.separatorStyle = .none

        return table
    }()

    private let loadingView = UIActivityIndicatorView(style: .large)


    init(viewModel: TaskListViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil,
                   bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError()
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
        setupTableView()
        bindViewModel()

        viewModel.fetchTasks()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        navigationController?.setNavigationBarHidden(
            true,
            animated: animated
        )
    }

    private func setupUI() {

        view.backgroundColor = UIColor(
            red: 0.96,
            green: 0.96,
            blue: 0.97,
            alpha: 1
        )

        view.addSubview(titleLabel)
        view.addSubview(tableView)
        view.addSubview(loadingView)

        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        tableView.translatesAutoresizingMaskIntoConstraints = false
        loadingView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor,constant: 24),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor,constant: 20),
            tableView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor,constant: 24),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            loadingView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loadingView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    private func setupTableView() {

        tableView.delegate = self
        tableView.dataSource = self

        tableView.register(
            TaskCell.self,
            forCellReuseIdentifier: TaskCell.identifier
        )

        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 140
    }

    private func bindViewModel() {
        viewModel.onReload = { [weak self] in
            self?.tableView.reloadData()
        }

        viewModel.onLoading = { [weak self] isLoading in
            isLoading
            ? self?.loadingView.startAnimating()
            : self?.loadingView.stopAnimating()
        }

        viewModel.onError = { [weak self] message in
            let alert = UIAlertController(
                title: "Error",
                message: message,
                preferredStyle: .alert
            )
            alert.addAction(
                UIAlertAction(
                    title: "OK",
                    style: .default
                )
            )

            self?.present(alert,
                          animated: true)
        }
    }
}

extension TaskListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfRows()
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: TaskCell.identifier,
            for: indexPath
        ) as? TaskCell else {

            return UITableViewCell()
        }

        let task = viewModel.task(at: indexPath.row)
        cell.configure(with: task)

        return cell
    }
}

extension TaskListViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let task = viewModel.task(at: indexPath.row)
        onTapTask?(task)
    }
}
