//
//  HomeView.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    @State private var selectedTab: Int = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            TaskListView()
            ContactsView()
            TagManagementView()
            CategoryManagementView()
            ProfileView()
        }
    }
}

#Preview {
    HomeView()
        .modelContainer(for: [
            Tasks.self,
            Tags.self,
            Categories.self,
            People.self,
            Business.self
        ], inMemory: false)
}
