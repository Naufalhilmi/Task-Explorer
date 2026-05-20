//
//  APIEndpoint.swift
//  Task Explorer
//
//  Created by Naufal Hilmi on 23/02/26.
//

import Foundation

enum APIEndpoint {
    
    case todos
    
    var baseURL: String {
        return "https://jsonplaceholder.typicode.com"
    }
    
    var path: String {
        switch self {
        case .todos:
            return "/todos"
        }
    }
    
    var method: HTTPMethod {
        switch self {
        case .todos:
            return .get
        }
    }
    
    var headers: [String: String] {
        return [
            "Content-Type": "application/json"
        ]
    }
}
