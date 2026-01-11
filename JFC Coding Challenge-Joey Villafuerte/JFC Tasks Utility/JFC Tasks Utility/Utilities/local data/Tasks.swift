//
//  Tasks.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import Foundation
import SwiftData

@Model
final class Tasks {
    var name: String
    var forTarget: String
    var status: String
    
    init(name: String, forTarget: String, status: String) {
        self.name = name
        self.forTarget = forTarget
        self.status = status
    }
}
