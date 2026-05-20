//
//  TaskCell.swift
//  Task Explorer
//
//  Created by Naufal Hilmi on 20/05/26.
//

import UIKit

final class TaskCell: UITableViewCell {

    static let identifier = "TaskCell"

    private let containerView: UIView = {

        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 20
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.05
        view.layer.shadowRadius = 8
        view.layer.shadowOffset = CGSize(width: 0, height: 4)

        return view
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.poppins(.bold, size: 20)

        label.textColor = .black
        label.numberOfLines = 0

        return label
    }()

    private let statusTitleLabel: UILabel = {

        let label = UILabel()

        label.text = "Status"
        label.font = UIFont.poppins(.semiBold, size: 15)

        label.textColor = .lightGray

        return label
    }()

    private let statusLabel: UILabel = {

        let label = UILabel()

        label.font = UIFont.poppins(.bold, size: 16)

        return label
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError()
    }

    private func setupUI() {

        selectionStyle = .none
        backgroundColor = .clear

        contentView.addSubview(containerView)

        containerView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([

            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8)
        ])

        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            createStatusStack()
        ])

        stack.axis = .vertical
        stack.spacing = 20

        containerView.addSubview(stack)

        stack.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([

            stack.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),
            stack.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -20)
        ])
    }

    private func createStatusStack() -> UIStackView {

        let stack = UIStackView(arrangedSubviews: [
            statusTitleLabel,
            statusLabel
        ])

        stack.axis = .horizontal
        stack.spacing = 8

        return stack
    }

    // MARK: - Configure

    func configure(with task: Task) {

        titleLabel.text = task.title

        statusLabel.text = task.completed
        ? "Completed"
        : "Pending"

        statusLabel.textColor = task.completed
        ? .systemGreen
        : .systemOrange
    }
}
