//
//  TagManagementView.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import SwiftUI
import SwiftData

struct TagManagementView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Query private var tags: [Tags]
    
    @State private var newTag = ""
    @State private var showAddNewTagAlert = false
    
    @State private var editingTag: Tags?
    @State private var editedTagName = ""
    
    var body: some View {
        
        NavigationStack {
            VStack(spacing: 0) {
                HomeHeader(title: "Tags", icon: "plus") {
                    showAddNewTagAlert = true
                }
                List(tags) { tag in
                    Text(tag.name)
                        .swipeActions(edge: .trailing) {
                            Button {
                                editTag(tag)
                            } label: {
                                Label("Edit", systemImage: "pencil")
                            }
                            .tint(.green)
                            
                            Button(role: .destructive) {
                                if let index = tags.firstIndex(where: { $0.id == tag.id }) {
                                    deleteTags(offsets: IndexSet(integer: index))
                                }
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                }
            }
            .alert("Add New Tag", isPresented: $showAddNewTagAlert) {
                TextField("Tag Name", text: $newTag)
                Button("Add Tag", action: addNewTagAction)
                Button("Cancel", role: .cancel) { newTag = "" }
            }
            
            .alert("Edit Tag", isPresented: Binding(
                get: { editingTag != nil },
                set: { if !$0 { editingTag = nil } }
            )) {
                TextField("Tag Name", text: $editedTagName)
                Button("Save", action: updateTagAction)
                Button("Cancel", role: .cancel) { editingTag = nil }
            }
        }
        .tabItem {
            Label("Tags", systemImage: "tag.fill")
        }
        .tag(2)
    }
}

extension TagManagementView {
    
    private func editTag(_ tag: Tags) {
        editingTag = tag
        editedTagName = tag.name
    }
    
    private func updateTagAction() {
        if let tag = editingTag {
            tag.name = editedTagName
            editingTag = nil
            editedTagName = ""
        }
    }

    private func addNewTagAction() {
        let newTag = Tags(name: newTag)
        modelContext.insert(newTag)
        $newTag.wrappedValue = ""
    }
    private func deleteTags(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(tags[index])
            }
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
