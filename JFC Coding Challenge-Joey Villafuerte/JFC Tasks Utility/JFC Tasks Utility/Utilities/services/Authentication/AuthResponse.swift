//
//  AuthResponse.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

struct AuthResponse: Codable {
    let accessToken: String
    let refreshToken: String
}
