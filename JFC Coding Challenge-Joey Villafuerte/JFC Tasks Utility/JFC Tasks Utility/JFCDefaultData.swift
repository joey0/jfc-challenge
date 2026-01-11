//
//  JFCDefaultData.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import SwiftData
import Foundation

@MainActor
func setupDefaultData(container: ModelContainer) {
    let context = container.mainContext
    
    do {
        try context.delete(model: Tasks.self)
        try context.delete(model: Tags.self)
        try context.delete(model: Categories.self)
        try context.delete(model: People.self)
        try context.delete(model: Business.self)
        
        print("All data cleared successfully.")
    } catch {
        print("Failed to clear data: \(error.localizedDescription)")
    }
    
    context.insert(
        UserProfile(
            name: "Joey Joseph Villafuerte",
            email: "user@email.com",
            password: "testuser123"
        )
    )
    
    let defaultTasks = [
        Tasks(name: "Register Task", forTarget: "Jollibee", status: "Completed"),
        Tasks(name: "Login Task", forTarget: "Jollibee", status: "Open"),
        Tasks(name: "Task Sample", forTarget: "Jollibee", status: "Open"),
        Tasks(name: "Support Task", forTarget: "John Doe", status: "Open"),
        Tasks(name: "Debug Task", forTarget: "John Doe", status: "Completed"),
    ]
    for task in defaultTasks {
        context.insert(task)
    }
    
    let defaultTags = [
        "Admin",
        "Developer",
        "Provider",
        "Consultant"
    ]
    for name in defaultTags {
        context.insert(Tags(name: name))
    }
    
    // Add Default Categories
    let defaultCategories = [
        "Supplier",
        "Contact",
        "Resource"
    ]
    for name in defaultCategories {
        context.insert(Categories(name: name))
    }
    
    // Add Default Business
    let defaultBusiness = [
        Business(
            name: "Jollibee",
            email: "jfc@email.com",
            category: "Supplier",
            tags: [
                "Admin", "Provider"
            ]
        )
    ]
    for business in defaultBusiness {
        context.insert(business)
    }
    
    // Add Default People
    let defaultPeople = [
        People(
            firstname: "John",
            lastname: "Doe",
            email: "john@jfc.com",
            phone: "+63 912 0000 0000",
            business: defaultBusiness.first!,
            tags: [
                "Developer", "Consultant"
            ]
        )
    ]
    for people in defaultPeople {
        context.insert(people)
    }
    
    // Save the context
    try? context.save()
}
