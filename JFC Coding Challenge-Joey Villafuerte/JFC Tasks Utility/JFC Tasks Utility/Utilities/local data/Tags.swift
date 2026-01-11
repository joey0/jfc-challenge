//
//  Tags.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import Foundation
import SwiftData

@Model
final class Tags {
    var name: String
    init(name: String) {
        self.name = name
    }
}
