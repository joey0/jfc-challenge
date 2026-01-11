//
//  Untitled.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import SwiftUI

struct CheckboxToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack {
            Image(systemName: configuration.isOn ? "checkmark.square.fill" : "square")
                .foregroundColor(configuration.isOn ? .blue : .secondary)
                .onTapGesture { configuration.isOn.toggle() }
            configuration.label
        }
    }
}
