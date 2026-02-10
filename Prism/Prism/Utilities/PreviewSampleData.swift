//
//  PreviewSampleData.swift
//  Prism
//
//  Created by Bachapally Sai Vardhan REDDY on 11/02/26.
//

import Foundation
import SwiftData

@MainActor
let previewContainer: ModelContainer = {
    do {
        let container = try ModelContainer(
            for: Transaction.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        let modelContext = container.mainContext
        
        // Sample Transactions to fill the charts
        let samples = [
            Transaction(title: "Apple Store", amount: 129.99, date: .now.addingTimeInterval(-86400 * 2), category: "Tech"),
            Transaction(title: "Whole Foods", amount: 54.20, date: .now.addingTimeInterval(-86400 * 1), category: "Groceries"),
            Transaction(title: "Monthly Salary", amount: 3500.00, date: .now.addingTimeInterval(-86400 * 5), category: "Salary", type: "Income"),
            Transaction(title: "Starbucks", amount: 6.50, date: .now, category: "Dining"),
            Transaction(title: "Netflix", amount: 15.99, date: .now.addingTimeInterval(-86400 * 10), category: "Tech"),
            Transaction(title: "Gas Station", amount: 45.00, date: .now.addingTimeInterval(-86400 * 3), category: "Misc")
        ]
        
        for transaction in samples {
            modelContext.insert(transaction)
        }
        
        return container
    } catch {
        fatalError("Failed to create preview container")
    }
}()
