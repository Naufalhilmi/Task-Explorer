//
//  TaskDetailViewModel.swift
//  Task Explorer
//
//  Created by Naufal Hilmi on 20/05/26.
//

import Foundation

final class TaskDetailViewModel {


    private let store = TaskCompletionStore()
    private(set) var task: Task

    var onUpdate: (() -> Void)?

    init(task: Task) {

        var updatedTask = task
        updatedTask.completed = store.isCompleted(
            taskId: task.id
        ) || task.completed

        self.task = updatedTask
    }

    var title: String {
        task.title
    }

    var statusText: String {
        task.completed
        ? "Completed"
        : "Pending"
    }

    func toggleCompletion() {

        task.completed.toggle()

        store.save(
            task.completed,
            for: task.id
        )

        onUpdate?()
    }
}
