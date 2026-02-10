//
//  Untitled.swift
//  Prism
//
//  Created by Bachapally Sai Vardhan REDDY on 11/02/26.
//

import Foundation
import SwiftData

@Model
final class Transaction {
    var title: String
    var amount: Double
    var date: Date
    var category: String
    var type: String // "Income" or "Expense"
    
    init(title: String, amount: Double, date: Date = .now, category: String, type: String = "Expense") {
        self.title = title
        self.amount = amount
        self.date = date
        self.category = category
        self.type = type
    }
}
