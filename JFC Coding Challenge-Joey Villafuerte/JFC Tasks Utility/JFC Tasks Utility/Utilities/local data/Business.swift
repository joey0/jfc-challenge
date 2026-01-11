//
//  Business.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import Foundation
import SwiftData

@Model
final class Business {
    var name: String
    var email: String
    var category: String
    var tags: [String]
    
    init(name: String, email: String, category: String, tags: [String]) {
        self.name = name
        self.email = email
        self.category = category
        self.tags = tags
    }
}
