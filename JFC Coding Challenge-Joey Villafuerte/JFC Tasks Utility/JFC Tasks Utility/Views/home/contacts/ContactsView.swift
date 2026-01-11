//
//  ContactsView.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import SwiftUI
import SwiftData

import SwiftUI
import SwiftData

struct ContactsView: View {
    @Environment(\.modelContext) private var modelContext
    
    @Query private var allBusinesses: [Business]
    @Query private var allTags: [Tags]
    @Query private var allPeople: [People]
    
    @State private var selectedTab: String = "People"
    let options = ["People", "Business"]
    
    // MARK: - State for Add Person Form
    @State private var showAddPersonSheet = false
    @State private var firstname = ""
    @State private var lastname = ""
    @State private var email = ""
    @State private var phone = ""
    @State private var selectedBusiness: Business?
    @State private var selectedTags: Set<Tags> = []
    
    // MARK: - State for Add Business
    @State private var showAddBusinessSheet = false
    @State private var businessName = ""
    @State private var businessEmail = ""
    @State private var selectedCategory: Categories? // Assuming you have a Categories model
    @State private var selectedBusinessTags: Set<Tags> = []
    @Query private var allCategories: [Categories]
    
    // MARK: - State for Editing
    @State private var editingPerson: People?
    @State private var editingBusiness: Business?

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                
                HomeHeader(title: "Contacts", icon: "plus") {
                    if selectedTab == "People" {
                        showAddPersonSheet = true
                    } else {
                        showAddBusinessSheet = true
                    }
                }
                
                Picker("Contact Type", selection: $selectedTab) {
                    ForEach(options, id: \.self) { option in
                        Text(option).tag(option)
                    }
                }
                .pickerStyle(.segmented)
                .padding()
                
                List {
                    if selectedTab == "People" {
                        Section("People") {
                            ForEach(allPeople) { person in
                                PeopleRow(
                                    name: "\(person.lastname), \(person.firstname)",
                                    email: person.email,
                                    phone: person.phone,
                                    business: person.business.name,
                                    tags: person.tags
                                )
                                .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                                    
                                    Button {
                                        startEditingPerson(person)
                                    } label: {
                                        Label("Edit", systemImage: "pencil")
                                    }
                                    .tint(.green)
                                    
                                    Button(role: .destructive) {
                                        modelContext.delete(person)
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }
                                }
                            }
                        }
                    } else {
                        Section("Business") {
                            ForEach(allBusinesses) { business in
                                BusinessRow(
                                    name: business.name,
                                    email: business.email,
                                    category: business.category,
                                    tags: business.tags
                                )
                                .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                                    
                                    Button {
                                        startEditingBusiness(business)
                                    } label: {
                                        Label("Edit", systemImage: "pencil")
                                    }
                                    .tint(.green)
                                    
                                    Button(role: .destructive) {
                                        modelContext.delete(business)
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }
                                }
                            }
                        }
                    }
                }
            }
            // MARK: - Add Person Sheet
            .sheet(isPresented: $showAddPersonSheet) {
                NavigationStack {
                    Form {
                        Section("Personal Details") {
                            TextField("First Name", text: $firstname)
                            TextField("Last Name", text: $lastname)
                        }
                        
                        Section("Contact Info") {
                            TextField("Email", text: $email)
                                .keyboardType(.emailAddress)
                                .textInputAutocapitalization(.never)
                            TextField("Phone", text: $phone)
                                .keyboardType(.phonePad)
                        }
                        
                        Section("Relationships") {
                            Picker("Business", selection: $selectedBusiness) {
                                Text("None").tag(nil as Business?)
                                ForEach(allBusinesses) { biz in
                                    Text(biz.name).tag(biz as Business?)
                                }
                            }
                            
                            NavigationLink("Select Tags (\(selectedTags.count))") {
                                TagMultiSelectView(availableTags: allTags, selectedTags: $selectedTags)
                            }
                        }
                    }
                    .navigationTitle("New Person")
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Cancel") { showAddPersonSheet = false }
                        }
                        ToolbarItem(placement: .confirmationAction) {
                            Button("Save") {
                                saveNewPerson()
                                showAddPersonSheet = false
                            }
                            .disabled(firstname.isEmpty || lastname.isEmpty)
                        }
                    }
                }
            }
            // MARK: - Add Business Sheet
            .sheet(isPresented: $showAddBusinessSheet) {
                NavigationStack {
                    Form {
                        Section("Business Details") {
                            TextField("Business Name", text: $businessName)
                            TextField("Email", text: $businessEmail)
                                .keyboardType(.emailAddress)
                                .textInputAutocapitalization(.never)
                        }
                        
                        Section("Categorization") {
                            Picker("Category", selection: $selectedCategory) {
                                Text("None").tag(nil as Categories?)
                                ForEach(allCategories) { category in
                                    Text(category.name).tag(category as Categories?)
                                }
                            }
                            
                            NavigationLink("Select Tags (\(selectedBusinessTags.count))") {
                                TagMultiSelectView(availableTags: allTags, selectedTags: $selectedBusinessTags)
                            }
                        }
                    }
                    .navigationTitle("New Business")
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Cancel") { showAddBusinessSheet = false }
                        }
                        ToolbarItem(placement: .confirmationAction) {
                            Button("Save") {
                                saveNewBusiness()
                                showAddBusinessSheet = false
                            }
                            .disabled(businessName.isEmpty)
                        }
                    }
                }
            }
        }
        .tabItem {
            Label("Contacts", systemImage: "person.2.fill")
        }
        .tag(1)
    }
}

// MARK: -- SAVE LOGIC
//
extension ContactsView {
    
    private func saveNewPerson() {
        
        guard let business = selectedBusiness else {
            print("Please select a business")
            return
        }
        
        let tagNames = Array(selectedTags).map { $0.name }
        
        if let person = editingPerson {
            person.firstname = firstname
            person.lastname = lastname
            person.email = email
            person.phone = phone
            person.business = business
            person.tags = tagNames
        } else {
            let newPerson = People(
                firstname: firstname,
                lastname: lastname,
                email: email,
                phone: phone,
                business: business,
                tags: Array(selectedTags).map { $0.name }
            )
            modelContext.insert(newPerson)
        }
        resetPersonFields()
    }
    
    private func saveNewBusiness() {
        let tagNames = Array(selectedBusinessTags).map { $0.name }
        
        if let business = editingBusiness {
            business.name = businessName
            business.email = businessEmail
            business.category = selectedCategory?.name ?? "Uncategorized"
            business.tags = Array(selectedBusinessTags).map { $0.name }
        } else {
            let newBusiness = Business(
                name: businessName,
                email: businessEmail,
                category: selectedCategory?.name ?? "Uncategorized",
                tags: Array(selectedBusinessTags).map { $0.name }
            )
            modelContext.insert(newBusiness)
        }
        resetBusinessFields()
    }
}

// MARK: -- HELPER FUNCTIONS
//
extension ContactsView {
    
    private func startEditingPerson(_ person: People) {
        editingPerson = person
        firstname = person.firstname
        lastname = person.lastname
        email = person.email
        phone = person.phone
        selectedBusiness = person.business
        // Matching tag names back to Tag objects
        selectedTags = Set(allTags.filter { person.tags.contains($0.name) })
        showAddPersonSheet = true
    }

    private func startEditingBusiness(_ business: Business) {
        editingBusiness = business
        businessName = business.name
        businessEmail = business.email
        selectedCategory = allCategories.first(where: { $0.name == business.category })
        selectedBusinessTags = Set(allTags.filter { business.tags.contains($0.name) })
        showAddBusinessSheet = true
    }

    private func resetPersonFields() {
        editingPerson = nil
        firstname = ""; lastname = ""; email = ""; phone = ""
        selectedBusiness = nil; selectedTags = []
    }

    private func resetBusinessFields() {
        editingBusiness = nil
        businessName = ""; businessEmail = ""
        selectedCategory = nil; selectedBusinessTags = []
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
