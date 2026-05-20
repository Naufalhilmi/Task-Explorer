//
//  TaskListViewModel.swift
//  Task Explorer
//
//  Created by Naufal Hilmi on 20/05/26.
//

import Foundation

final class TaskListViewModel {

    private let service: TaskService

    private(set) var tasks: [Task] = []

    var onReload: (() -> Void)?
    var onError: ((String) -> Void)?
    var onLoading: ((Bool) -> Void)?


    init(service: TaskService = TaskService()) {
        self.service = service
    }

    func fetchTasks() {
        onLoading?(true)
        service.fetchTasks { [weak self] result in
            guard let self else { return }
            self.onLoading?(false)
            switch result {
                
            case .success(let tasks):
                self.tasks = tasks
                self.onReload?()
            case .failure(let error):
                self.onError?(error.localizedDescription)
            }
        }
    }

    func numberOfRows() -> Int {
        tasks.count
    }

    func task(at index: Int) -> Task {
        tasks[index]
    }
    
    func updateTask(_ updatedTask: Task) {
        guard let index = tasks.firstIndex(
            where: { $0.id == updatedTask.id }
        ) else {
            return
        }

        tasks[index] = updatedTask
        onReload?()
    }
}
