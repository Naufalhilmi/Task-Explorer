//
//  TaskCompletionStore.swift
//  Task Explorer
//
//  Created by Naufal Hilmi on 20/05/26.
//

import Foundation

final class TaskCompletionStore {

    private let key = "completed_task_ids"

    func save(_ completed: Bool, for taskId: Int) {

        var ids = load()
        if completed {
            if !ids.contains(taskId) {
                ids.append(taskId)
            }
        } else {
            ids.removeAll { $0 == taskId }
        }

        UserDefaults.standard.set(ids, forKey: key)
    }

    func load() -> [Int] {

        UserDefaults.standard.array(forKey: key)
        as? [Int] ?? []
    }

    func isCompleted(taskId: Int) -> Bool {
        load().contains(taskId)
    }
}
