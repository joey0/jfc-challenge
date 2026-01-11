//
//  CategoryManagementView.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import SwiftUI
import SwiftData

struct CategoryManagementView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Query private var categories: [Categories]
    
    @State private var newCategory = ""
    @State private var showAddNewCategoryAlert = false
    
    @State private var editingCategory: Categories?
    @State private var editedCategoryName = ""
    
    var body: some View {
        
        NavigationStack {
            VStack(spacing: 0) {
                HomeHeader(title: "Categories", icon: "plus") {
                    showAddNewCategoryAlert = true
                }
                List(categories) { category in
                    Text(category.name)
                        .swipeActions(edge: .trailing) {
                            Button {
                                editCategory(category)
                            } label: {
                                Label("Edit", systemImage: "pencil")
                            }
                            .tint(.green)

                            Button(role: .destructive) {
                                deleteCategory(category)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                }
            }
            .alert("Add New Category", isPresented: $showAddNewCategoryAlert) {
                TextField("Category Name", text: $newCategory)
                Button("Add Category", action: addNewCategoryAction)
                Button("Cancel", role: .cancel) { newCategory = "" }
            }
            .alert("Edit Category", isPresented: .constant(editingCategory != nil), presenting: editingCategory) { _ in
                TextField("Category Name", text: $editedCategoryName)
                Button("Update", action: updateCategoryAction)
                Button("Cancel", role: .cancel) { editingCategory = nil; editedCategoryName = "" }
            } message: { _ in
                Text("Update the category name.")
            }
        }
        .tabItem {
            Label("Categories", systemImage: "square.grid.2x2.fill")
        }
        .tag(3)
    }
}

extension CategoryManagementView {
    
    private func editCategory(_ category: Categories) {
        editingCategory = category
        editedCategoryName = category.name
    }
    
    private func updateCategoryAction() {
        if let category = editingCategory {
            category.name = editedCategoryName
            editingCategory = nil
            editedCategoryName = ""
        }
    }

    private func addNewCategoryAction() {
        let newCategory = Categories(name: newCategory)
        modelContext.insert(newCategory)
        $newCategory.wrappedValue = ""
    }
    private func deleteCategory(_ category: Categories) {
        withAnimation {
            modelContext.delete(category)
        }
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
