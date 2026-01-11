//
//  APIEndpoint.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import Foundation

public protocol APIEndpoint {
    var url: URL { get }
    var path: String { get }
    var method: APIHTTPMethod { get }
    var header: [String: String]? { get }
    var body: Data? { get }
    var parameters: [String: Any]? { get }
}
