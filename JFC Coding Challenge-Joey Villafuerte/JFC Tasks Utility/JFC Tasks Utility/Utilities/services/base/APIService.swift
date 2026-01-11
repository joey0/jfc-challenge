//
//  APIService.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import Foundation
import Combine

class APIService<T: APIEndpoint> {
    
    func request<U: Decodable>(_ request: T, type: U.Type) -> AnyPublisher<U, Error> {
        
        let url = request.url.appendingPathComponent(request.path)
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = request.method.rawValue
        urlRequest.httpBody = request.body
        request.header?.forEach { key, value in
            urlRequest.addValue(value, forHTTPHeaderField: key)
        }
        
        return URLSession.shared.dataTaskPublisher(for: urlRequest)
            .subscribe(on: DispatchQueue.global(qos: .background))
            .tryMap { data, response -> Data in
                guard
                    let httpResponse = response as? HTTPURLResponse,
                        (200...299).contains(httpResponse.statusCode)
                else {
                    throw URLError(.badServerResponse)
                }
                return data
            }
            .decode(type: U.self, decoder: JSONDecoder())
            .eraseToAnyPublisher()
    }
    
    func syncRequest<U: Decodable>(_ request: T, type: U.Type) async throws -> U {
        
        let url = request.url.appendingPathComponent(request.path)
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = request.method.rawValue
        urlRequest.httpBody = request.body
        request.header?.forEach { key, value in
            urlRequest.addValue(value, forHTTPHeaderField: key)
        }

        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        
        guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        
        do {
            return try JSONDecoder().decode(U.self, from: data)
        } catch {
            throw error
        }
    }
}

