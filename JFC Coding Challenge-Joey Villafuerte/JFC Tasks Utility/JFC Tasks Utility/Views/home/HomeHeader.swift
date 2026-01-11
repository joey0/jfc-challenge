//
//  HomeHeader.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import SwiftUI

struct HomeHeader: View {
    let title: String
    var icon: String? = nil
    var action: (() -> Void)? = nil
    
    var body: some View {
        HStack(spacing: 12) {
            
            Image(.jblogo)
                .resizable()
                .scaledToFit()
                .frame(width: 30, height: 30)
                .foregroundColor(.blue)
            
            VStack(alignment: .leading, spacing: 0) {
                Text("JFC Utility")
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.secondary)
                
                Text(title)
                    .font(.title2)
                    .bold()
            }
            
            Spacer()
            
            if let icon = icon, let action = action {
                Button(action: action) {
                    Image(systemName: icon)
                        .font(.title2)
                        .foregroundColor(.primary)
                }
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
        .background(Color(.systemBackground))
    }
}
