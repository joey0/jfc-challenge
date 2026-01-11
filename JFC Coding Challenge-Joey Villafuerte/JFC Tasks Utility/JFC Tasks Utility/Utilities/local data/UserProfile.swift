//
//  UserProfile.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import Foundation
import SwiftData

@Model
final class UserProfile {
    var name: String
    var email: String
    var password: String
    
    init(name: String, email: String, password: String) {
        self.name = name
        self.email = email
        self.password = password
    }
}
