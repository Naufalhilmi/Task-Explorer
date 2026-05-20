//
//  TaskService.swift
//  Task Explorer
//
//  Created by Naufal Hilmi on 20/05/26.
//

import Foundation

final class TaskService {
    
    private let apiClient: APIClientProtocol

    init(apiClient: APIClientProtocol = APIClient()) {
        self.apiClient = apiClient
    }

    func fetchTasks(
        completion: @escaping(Result<[Task], APIError>) -> Void
    ) {

        apiClient.request(
            endpoint: .todos,
            type: [Task].self,
            completion: completion
        )
    }
}
