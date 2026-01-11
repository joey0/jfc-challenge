//
//  TagMultiSelectView.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import SwiftUI

struct TagMultiSelectView: View {
    let availableTags: [Tags]
    @Binding var selectedTags: Set<Tags>
    
    var body: some View {
        List(availableTags) { tag in
            Button {
                if selectedTags.contains(tag) {
                    selectedTags.remove(tag)
                } else {
                    selectedTags.insert(tag)
                }
            } label: {
                HStack {
                    Text(tag.name)
                    Spacer()
                    if selectedTags.contains(tag) {
                        Image(systemName: "checkmark").foregroundColor(.blue)
                    }
                }
            }
            .foregroundColor(.primary)
        }
        .navigationTitle("Tags")
    }
}
