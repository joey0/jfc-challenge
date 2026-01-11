//
//  LoginViewModel.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import SwiftUI
import SwiftData
import Combine
import Security

class LoginViewModel: ObservableObject {
    
    var authService: AuthService
    init(authService: AuthService? = nil) {
        self.authService = authService ?? AuthService()
    }
    
    private let tokenKey = "com.jfc.auth.jwtToken"
    
    @Published var isAuthenticated = false
}

// MARK: -- Public functions
//
extension LoginViewModel {
    func login(email: String, password: String) async {
        do {
            let result = try await self.authService.fakeLogin(email: email, password: password)
            saveToken(result.accessToken)
            isAuthenticated = true
        } catch {
            print("error: \(error.localizedDescription)")
            isAuthenticated = false
        }
    }
}


// MARK: -- Private functions
//
extension LoginViewModel {
    
    private func saveToken(_ token: String) {
        let data = Data(token.utf8)
        let query = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: tokenKey,
            kSecValueData: data
        ] as [CFString : Any]
        
        SecItemDelete(query as CFDictionary) // Clear old token
        SecItemAdd(query as CFDictionary, nil)
    }
}
