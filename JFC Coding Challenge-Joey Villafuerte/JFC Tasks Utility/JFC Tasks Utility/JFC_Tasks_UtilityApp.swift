//
//  JFC_Tasks_UtilityApp.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import SwiftUI
import SwiftData

@main
struct JFC_Tasks_UtilityApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            UserProfile.self,
            Tasks.self,
            Tags.self,
            Categories.self,
            People.self,
            Business.self
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    @StateObject private var rootManager: RootManager = RootManager()

    var body: some Scene {
        WindowGroup {
            rootManager.rootView()
                .environmentObject(rootManager)
                .onAppear {
                    setupDefaultData(container: sharedModelContainer)
                }
        }
        .modelContainer(sharedModelContainer)
    }
}
