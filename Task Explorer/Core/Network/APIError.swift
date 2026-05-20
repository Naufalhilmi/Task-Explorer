//
//  APIError.swift
//  Task Explorer
//
//  Created by Naufal Hilmi on 23/02/26.
//

import Foundation

enum APIError: Error {
    
    case invalidURL
    case invalidResponse
    case decodingError
    case network(Error)
    case serverError(Int)
    case unknown
    
    var localizedDescription: String {
        switch self {
        case .invalidURL:
            return "Invalid URL"
            
        case .invalidResponse:
            return "Invalid Response"
            
        case .decodingError:
            return "Failed to decode response"
            
        case .network(let error):
            return error.localizedDescription
            
        case .serverError(let code):
            return "Server Error: \(code)"
            
        case .unknown:
            return "Unknown Error"
        }
    }
}
