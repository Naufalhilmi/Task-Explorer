//
//  APIClient.swift
//  Task Explorer
//
//  Created by Naufal Hilmi on 23/02/26.
//

import Foundation

final class APIClient: APIClientProtocol {
    
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func request<T: Decodable>(
        endpoint: APIEndpoint,
        type: T.Type,
        completion: @escaping(Result<T, APIError>) -> Void
    ) {
        
        let urlString = endpoint.baseURL + endpoint.path
        guard let url = URL(string: urlString) else {
            completion(.failure(.invalidURL))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        endpoint.headers.forEach {
            request.setValue($1, forHTTPHeaderField: $0)
        }
        
        session.dataTask(with: request) { data, response, error in
            
            if let error {
                DispatchQueue.main.async {
                    completion(.failure(.network(error)))
                }
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse else {
                DispatchQueue.main.async {
                    completion(.failure(.invalidResponse))
                }
                return
            }
            
            guard 200...299 ~= httpResponse.statusCode else {
                DispatchQueue.main.async {
                    completion(.failure(.serverError(httpResponse.statusCode)))
                }
                return
            }
            
            guard let data else {
                DispatchQueue.main.async {
                    completion(.failure(.invalidResponse))
                }
                return
            }
            
            do {
                
                let decoded = try JSONDecoder().decode(type, from: data)
                
                DispatchQueue.main.async {
                    completion(.success(decoded))
                }
                
            } catch {
                
                DispatchQueue.main.async {
                    completion(.failure(.decodingError))
                }
            }
            
        }.resume()
    }
}
