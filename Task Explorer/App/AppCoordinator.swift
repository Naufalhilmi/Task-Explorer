//
//  AppCoordinator.swift
//  Task Explorer
//
//  Created by Naufal Hilmi on 23/02/26.
//

import UIKit

final class AppCoordinator {
    
    private let window: UIWindow
    private let navigationController = UINavigationController()
    
    init(window: UIWindow) {
        self.window = window
    }
    
    func start() {
        showTaskList()
        
        window.rootViewController = navigationController
        window.makeKeyAndVisible()
    }
    
    private func showTaskList() {
        
        let viewModel = TaskListViewModel()
        let viewController = TaskListViewController(viewModel: viewModel)
        
        viewController.onTapTask = { [weak self] task in
            self?.showTaskDetail(task,from: viewModel)
        }
        
        navigationController.pushViewController(viewController,animated: false)
    }
    
    private func showTaskDetail(_ task: Task, from viewModel: TaskListViewModel) {
        
        let detailViewModel = TaskDetailViewModel(task: task)
        let viewController = TaskDetailViewController(viewModel: detailViewModel)
        
        viewController.onTaskUpdated = { updatedTask in
            viewModel.updateTask(updatedTask)
        }
        
        navigationController.pushViewController(viewController,animated: true)
    }
}
