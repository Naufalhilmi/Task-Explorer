//
//  TaskDetailViewController.swift
//  Task Explorer
//
//  Created by Naufal Hilmi on 20/05/26.
//

import UIKit

final class TaskDetailViewController: UIViewController {
    
    private let viewModel: TaskDetailViewModel
    var onTaskUpdated: ((Task) -> Void)?
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.poppins(.bold, size: 28)
        label.textColor = .black
        label.numberOfLines = 0

        return label
    }()

    private let statusLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.poppins(.semiBold, size: 20)
        return label
    }()

    private let toggleButton: UIButton = {

        let button = UIButton(type: .system)
        button.layer.cornerRadius = 16
        button.titleLabel?.font = .systemFont(
            ofSize: 18,
            weight: .bold
        )

        button.tintColor = .white
        return button
    }()

    init(viewModel: TaskDetailViewModel) {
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
        bindViewModel()
        configureData()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        navigationController?.setNavigationBarHidden(
            false,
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

        navigationItem.title = "Task Detail"

        view.addSubview(titleLabel)
        view.addSubview(statusLabel)
        view.addSubview(toggleButton)

        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        statusLabel.translatesAutoresizingMaskIntoConstraints = false
        toggleButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor,constant: 40),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor,constant: 24),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor,constant: -24),
            statusLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor,constant: 24),
            statusLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            toggleButton.topAnchor.constraint(equalTo: statusLabel.bottomAnchor,constant: 40),
            toggleButton.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            toggleButton.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            toggleButton.heightAnchor.constraint(equalToConstant: 56)
        ])

        toggleButton.addTarget(
            self,
            action: #selector(toggleTapped),
            for: .touchUpInside
        )
    }

    private func bindViewModel() {
        viewModel.onUpdate = { [weak self] in
            self?.configureData()
        }
    }

    private func configureData() {
        titleLabel.text = viewModel.title
        statusLabel.text = viewModel.statusText
        let isCompleted = viewModel.task.completed
        statusLabel.textColor = isCompleted
        ? .systemGreen
        : .systemOrange

        toggleButton.setTitle(
            isCompleted
            ? "Mark as Pending"
            : "Mark as Completed",
            for: .normal
        )

        toggleButton.backgroundColor = isCompleted
        ? .systemOrange
        : .systemGreen
    }

    @objc private func toggleTapped() {
        viewModel.toggleCompletion()
        onTaskUpdated?(viewModel.task)
    }
}
