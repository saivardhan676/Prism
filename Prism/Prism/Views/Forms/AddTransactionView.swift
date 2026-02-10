//
//  AddTransactionView.swift
//  Prism
//
//  Created by Bachapally Sai Vardhan REDDY on 11/02/26.
//

import SwiftUI
import SwiftData

struct AddTransactionView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    // Form State
    @State private var title = ""
    @State private var amount: Double = 0.0
    @State private var category = "Groceries"
    @State private var type = "Expense"
    @State private var date = Date()
    
    let categories = ["Groceries", "Tech", "Rent", "Salary", "Dining", "Travel", "Misc"]
    let types = ["Expense", "Income"]
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Transaction Info") {
                    TextField("Title (e.g. Apple Music)", text: $title)
                    
                    HStack {
                        Text("$")
                        TextField("0.00", value: $amount, format: .number)
                            .keyboardType(.decimalPad)
                    }
                }
                
                Section("Classification") {
                    Picker("Type", selection: $type) {
                        ForEach(types, id: \.self) { Text($0) }
                    }
                    .pickerStyle(.segmented)
                    
                    Picker("Category", selection: $category) {
                        ForEach(categories, id: \.self) { Text($0) }
                    }
                    
                    DatePicker("Date", selection: $date, displayedComponents: .date)
                }
            }
            .navigationTitle("New Flow")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        save()
                    }
                    .fontWeight(.bold)
                    .disabled(title.isEmpty || amount == 0)
                }
            }
        }
    }
    
    private func save() {
        let newTransaction = Transaction(
            title: title,
            amount: amount,
            date: date,
            category: category,
            type: type
        )
        modelContext.insert(newTransaction)
        dismiss()
    }
}
