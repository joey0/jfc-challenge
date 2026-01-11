//
//  PeopleRow.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import SwiftUI

struct PeopleRow: View {
    let name: String
    let email: String
    let phone: String
    let business: String
    let tags: [String]

    var body: some View {
        HStack(alignment: .center, spacing: 16) {
            
            VStack(alignment: .leading, spacing: 4) {
                Text(name)
                    .font(.headline)
                
                Group {
                    Label(email, systemImage: "envelope")
                    Label(phone, systemImage: "phone")
                }
                .font(.caption)
                .foregroundColor(.secondary)
                
                Spacer()
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 6) {
                Text(business)
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                ForEach(tags, id: \.self) { tag in
                    Text(tag)
                        .font(.system(size: 10, weight: .bold))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(Color.blue.opacity(0.1))
                        .foregroundColor(.blue)
                        .clipShape(Capsule())
                }
            }
        }
        .padding(.vertical, 4)
    }
}
