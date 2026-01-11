//
//  Untitled.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import SwiftUI
import SwiftData

struct ProfileView: View {
    
    @EnvironmentObject var rootManager: RootManager
    @Environment(\.modelContext) private var modelContext
    
    @Query private var userProfile: [UserProfile]
    
    @State private var showPasswordAlert = false
    @State private var showEditProfile = false
    @State private var userName = ""
    @State private var userEmail = ""
    
    var body: some View {
        
        NavigationStack {
            VStack(spacing: 0) {
                HomeHeader(title: userProfile.first?.name ?? "Profile")
                
                List {
                    Section(header: Text("Account Settings")) {
                        
                        Button {
                            showEditProfile = true
                        } label: {
                            Label("Profile Information", systemImage: "person.circle")
                                .foregroundColor(.primary)
                        }
                        .sheet(isPresented: $showEditProfile) {
                            NavigationStack {
                                Form {
                                    Section(header: Text("User Details"), footer: Text("Email address cannot be changed.")) {
                                        TextField("Name", text: $userName)
                                        
                                        TextField("Email", text: $userEmail)
                                            .foregroundColor(.secondary)
                                            .disabled(true)
                                    }
                                }
                                .navigationTitle("Edit Profile")
                                .toolbar {
                                    ToolbarItem(placement: .confirmationAction) {
                                        Button("Done") {
                                            showEditProfile = false
                                            withAnimation {
                                                if let user = userProfile.first {
                                                    user.name = userName
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            .presentationDetents([.medium]) // Makes the sheet take up half the screen
                        }
                        
                        Button {
                            showPasswordAlert = true
                        } label: {
                            Label("Update Password", systemImage: "key")
                                .foregroundColor(.primary) // Keeps text color consistent with other rows
                        }
                        .alert("Update Password", isPresented: $showPasswordAlert) {
                            Button("Okay", role: .cancel) { }
                        } message: {
                            Text("Feature disabled, please contact support.")
                        }
                    }
                    
                    Section {
                        Button(role: .destructive) {
                            rootManager.root = .login
                        } label: {
                            Label("Logout", systemImage: "arrow.right.circle.fill")
                                .fontWeight(.bold)
                        }
                    }
                }
                .listStyle(.insetGrouped)
            }
            .onAppear {
                if let profile = userProfile.first {
                    userName = profile.name
                    userEmail = profile.email
                }
            }
        }
        .tabItem {
            Label("Profile", systemImage:  "person.crop.circle")
        }
        .tag(4)
    }
}

#Preview {
    HomeView()
        .modelContainer(for: [
            UserProfile.self,
            Tasks.self,
            Tags.self,
            Categories.self,
            People.self,
            Business.self
        ], inMemory: false)
}
