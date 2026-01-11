//
//  LoginView.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import SwiftUI
import SwiftData

struct LoginView: View {
    
    @EnvironmentObject var rootManager: RootManager
    
    @StateObject private var viewModel: LoginViewModel = LoginViewModel()
    
    @State private var email = "user@email.com"
    @State private var password = "testuser123"
    @State private var rememberMe = false
    @State private var isLoading = false
    @State private var showForgotPasswordAlert = false
    
    private let savedEmailKey = "saved_email"
    private let rememberMeKey = "remember_me"
    
    private let userDefaults = UserDefaults.standard

    private var isFormInvalid: Bool {
        email.trimmingCharacters(
            in: .whitespacesAndNewlines
        ).isEmpty || password.isEmpty
    }

    var body: some View {
        VStack(spacing: 20) {
            
            Image(.jblogo)

            VStack(alignment: .leading, spacing: 15) {
                TextField("Email", text: $email)
                    .textFieldStyle(.roundedBorder)
                    .autocorrectionDisabled(true)
                    .textInputAutocapitalization(.never)
                    .keyboardType(.emailAddress)
                
                SecureField("Password", text: $password)
                    .textFieldStyle(.roundedBorder)
                
                HStack {
                    Toggle(isOn: $rememberMe) {
                        Text("Remember Me")
                            .font(.subheadline)
                    }
                    .toggleStyle(CheckboxToggleStyle())
                    
                    Spacer()
                    
                    Button("Forgot Password?") {
                        showForgotPasswordAlert = true
                    }
                    .font(.subheadline)
                    .foregroundColor(.blue)
                }
            }
            .padding(.horizontal)

            Button {
                handleLogin()
            } label: {
                Group {
                    if isLoading {
                        ProgressView()
                            .tint(.white)
                    } else {
                        Text("Login")
                            .fontWeight(.semibold)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(isFormInvalid ? Color.gray.opacity(0.5) : Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            .padding(.horizontal)
            .disabled(isFormInvalid || isLoading)
        }
        .onAppear(perform: loadSavedCredentials)
        .alert("Reset Password", isPresented: $showForgotPasswordAlert) {
            TextField("Enter your email", text: $email)
            Button("Send Reset Link", action: sendPasswordReset)
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("We will send a password reset link to your registered email address.")
        }
        .onChange(of: viewModel.isAuthenticated) { oldValue, newValue in
            if newValue {
                rootManager.root = .home
            }
        }
    }
}

// MARK: -- Private functions
//
extension LoginView {
    
    private func handleLogin() {
        isLoading = true
        
        if rememberMe {
            userDefaults.set(email, forKey: savedEmailKey)
            userDefaults.set(true, forKey: rememberMeKey)
        } else {
            userDefaults.removeObject(forKey: savedEmailKey)
            userDefaults.set(false, forKey: rememberMeKey)
        }
        
        Task {
            await viewModel.login(email: email, password: password)
            isLoading = false
        }
    }

    private func loadSavedCredentials() {
        rememberMe = userDefaults.bool(forKey: rememberMeKey)
        if rememberMe {
            email = userDefaults.string(forKey: savedEmailKey) ?? ""
        }
    }
    
    private func sendPasswordReset() {
        print("Reset link requested for \(email)")
    }
}

#Preview {
    LoginView()
}
