//
//  TaskRow.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import SwiftUI

struct TaskRow: View {
    let title: String
    let forUser: String
    let status: String

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                HStack {
                    Text(title)
                        .font(.headline)
                }
                
                Text("For: \(forUser)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            Spacer()
            Text(status)
                .font(.caption)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(status.lowercased() == "open" ? .orange.opacity(0.1) : .green.opacity(0.1))
                .cornerRadius(8)
        }
        .padding(.vertical, 4)
    }
}
