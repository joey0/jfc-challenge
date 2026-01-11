//
//  AuthService.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import Foundation
import Security // Required for Keychain
import Combine

@MainActor
class AuthService: APIServiceExt<AuthEndpoint>, ObservableObject {
    
    func fakeLogin(email: String, password: String) async throws -> AuthResponse {
        try await Task.sleep(nanoseconds: 1 * 1_000_000_000)
        
        if email == "user@email.com" && password == "testuser123" {
            return AuthResponse(
                accessToken: "dummy_header.eyJ1c2VyIjoiaGVsbG8ifQ.dummy_signature",
                refreshToken: "dummy_refresh_token"
            )
        } else {
            throw NSError(domain: "AuthError", code: 401, userInfo: [NSLocalizedDescriptionKey: "Invalid credentials"])
        }
    }
    
    func login(email: String, password: String) async throws -> AuthResponse {
        do {
            let response = try await self.service.syncRequest(
                .login(
                    email: email,
                    password: password
                ),
                type: AuthResponse.self
            )
            return response
        } catch {
            throw error
        }
    }
}

