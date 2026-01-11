//
//  People.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import Foundation
import SwiftData

@Model
final class People {
    var firstname: String
    var lastname: String
    var email: String
    var phone: String
    var business: Business
    var tags: [String]
    
    init(firstname: String, lastname: String, email: String, phone: String, business: Business, tags: [String]) {
        self.firstname = firstname
        self.lastname = lastname
        self.email = email
        self.phone = phone
        self.business = business
        self.tags = tags
    }
}
