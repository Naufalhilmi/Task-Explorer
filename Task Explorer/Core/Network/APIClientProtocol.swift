//
//  APIClientProtocol.swift
//  Task Explorer
//
//  Created by Naufal Hilmi on 20/05/26.
//

import Foundation

protocol APIClientProtocol {
    
    func request<T: Decodable>(
        endpoint: APIEndpoint,
        type: T.Type,
        completion: @escaping(Result<T, APIError>) -> Void
    )
}
