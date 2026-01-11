//
//  RootManager.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

import SwiftUI
import Combine

class RootManager: ObservableObject {
    
    enum Root {
        case login
        case home
    }
    
    @Published var root: Root = .login
    
    func rootView() -> some View {
        Group {
            switch root {
            case .login:
                LoginView()
            case .home:
                HomeView()
            }
        }
    }
}
