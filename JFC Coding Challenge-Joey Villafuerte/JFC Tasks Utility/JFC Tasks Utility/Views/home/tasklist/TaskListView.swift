//
//  TaskListView.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import SwiftUI
import SwiftData

struct TaskListView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Query private var tasks: [Tasks]
    
    @State private var selectedTab: String = "Open"
    let options = ["Open", "Completed"]
    
    @State private var showAddTaskSheet = false

    @State private var taskName = ""
    @State private var selectedPerson: People?
    @State private var selectedBusiness: Business?
    @State private var targetType: String = "Person"

    @Query private var allPeople: [People]
    @Query private var allBusinesses: [Business]

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                HomeHeader(title: "My Tasks", icon: "plus") {
                    showAddTaskSheet = true
                }
                
                Picker("Task Status", selection: $selectedTab) {
                    ForEach(options, id: \.self) { option in
                        Text(option).tag(option)
                    }
                }
                .pickerStyle(.segmented)
                .padding()
                
                List {
                    if selectedTab == "Open" {
                        Section("Open Tasks") {
                            ForEach(tasks.filter { $0.status.lowercased() == selectedTab.lowercased() }) { task in
                                TaskRow(
                                    title: task.name,
                                    forUser: task.forTarget,
                                    status: task.status
                                )
                                // SWIPE RIGHT -> TO COMPLETE
                                .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                    Button {
                                        updateTaskStatus(task, status: .completed)
                                    } label: {
                                        Label("Complete", systemImage: "checkmark")
                                    }
                                    .tint(.green)
                                }
                            }
                        }
                    } else {
                        Section("Completed Tasks") {
                            
                            ForEach(tasks.filter { $0.status.lowercased() == selectedTab.lowercased() }) { task in
                                TaskRow(
                                    title: task.name,
                                    forUser: task.forTarget,
                                    status: task.status
                                )
                                // SWIPE RIGHT <- RE-OPEN
                                .swipeActions(edge: .leading, allowsFullSwipe: true) {
                                    Button {
                                        updateTaskStatus(task, status: .open)
                                    } label: {
                                        Label("Re-open", systemImage: "arrow.uturn.backward")
                                    }
                                    .tint(.orange)
                                }
                            }
                        }
                    }
                }
                .listStyle(.insetGrouped)
            }
            .sheet(isPresented: $showAddTaskSheet) {
                NavigationStack {
                    Form {
                        Section("Task Details") {
                            TextField("What needs to be done?", text: $taskName)
                        }
                        
                        Section("Assign To") {
                            Picker("Target Type", selection: $targetType) {
                                Text("Person").tag("Person")
                                Text("Business").tag("Business")
                            }
                            .pickerStyle(.segmented)
                            
                            if targetType == "Person" {
                                Picker("Select Person", selection: $selectedPerson) {
                                    Text("None").tag(nil as People?)
                                    ForEach(allPeople) { person in
                                        Text("\(person.lastname), \(person.firstname)").tag(person as People?)
                                    }
                                }
                            } else {
                                Picker("Select Business", selection: $selectedBusiness) {
                                    Text("None").tag(nil as Business?)
                                    ForEach(allBusinesses) { biz in
                                        Text(biz.name).tag(biz as Business?)
                                    }
                                }
                            }
                        }
                    }
                    .navigationTitle("New Task")
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Cancel") { showAddTaskSheet = false }
                        }
                        ToolbarItem(placement: .confirmationAction) {
                            Button("Save") {
                                saveTask()
                                showAddTaskSheet = false
                            }
                            .disabled(taskName.isEmpty || (selectedPerson == nil && selectedBusiness == nil))
                        }
                    }
                }
            }
        }
        .tabItem {
            Label("Tasks", systemImage: "checkmark.circle.fill")
        }
        .tag(0)
    }
    
    private func saveTask() {
        let targetName: String
        
        if targetType == "Person", let person = selectedPerson {
            targetName = "\(person.lastname), \(person.firstname)"
        } else if let business = selectedBusiness {
            targetName = business.name
        } else {
            return
        }
        
        let newTask = Tasks(
            name: taskName,
            forTarget: targetName,
            status: "Open"
        )
        
        modelContext.insert(newTask)
        
        taskName = ""
        selectedPerson = nil
        selectedBusiness = nil
    }
    
    private func updateTaskStatus(_ task: Tasks, status: TaskStatus) {
        withAnimation {
            task.status = status.rawValue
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
