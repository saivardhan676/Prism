//
//  PrismApp.swift
//  Prism
//
//  Created by Bachapally Sai Vardhan REDDY on 11/02/26.
//

import SwiftUI
import SwiftData

@main
struct PrismApp: App {
    let container: ModelContainer
    
    init() {
        do {
            container = try ModelContainer(for: Transaction.self)
        } catch {
            fatalError("Failed to initialize SwiftData container")
        }
    }

    var body: some Scene {
        WindowGroup {
            MainTabView()
        }
        .modelContainer(container)
    }
}
