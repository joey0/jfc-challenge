//
//  AuthEndpoint.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import Foundation

enum AuthEndpoint: APIEndpoint {
    case login(email: String, password: String)
}

extension AuthEndpoint {
    
    var url: URL {
        switch self {
        case .login:
            return URL(string: "https://your-api.com")!
        }
    }
    
    var path: String {
        switch self {
        case .login:
            return "/login"
        }
    }
    
    var method: APIHTTPMethod {
        switch self {
        case .login:
            return .post
        }
    }
    
    var header: [String: String]? {
        switch self {
        case .login:
            return [
                "Content-Type": "application/json"
            ]
        }
    }
    
    var body: Data? {
        switch self {
        case .login(let email, let password):
            return try? JSONSerialization.data(withJSONObject: [
                "email": email, "password": password
            ])
        }
    }
    
    var parameters: [String: Any]? {
        switch self {
        case .login:
            return nil
        }
    }
}
