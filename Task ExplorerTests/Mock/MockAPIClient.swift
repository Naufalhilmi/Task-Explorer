//
//  MockAPIClient.swift
//  Task ExplorerTests
//
//  Created by Naufal Hilmi on 20/05/26.
//

import XCTest
import Foundation
@testable import Task_Explorer

final class MockAPIClient: APIClientProtocol {

    var mockResult: Any?

    func request<T>(
        endpoint: APIEndpoint,
        type: T.Type,
        completion: @escaping(Result<T, APIError>) -> Void
    ) where T : Decodable {

        if let result = mockResult as? T {

            completion(.success(result))

        } else {

            completion(.failure(.unknown))
        }
    }
}
