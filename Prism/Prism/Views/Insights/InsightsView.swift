//
//  InsightsView.swift
//  Prism
//
//  Created by Bachapally Sai Vardhan REDDY on 11/02/26.
//

import SwiftUI
import SwiftData
import Charts

struct InsightsView: View {
    @Query private var transactions: [Transaction]
    
    // Filter only expenses for the chart
    var expenses: [Transaction] {
        transactions.filter { $0.type == "Expense" }
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.prismBackground.ignoresSafeArea()
                
                List {
                    // 1. The Donut Chart
                    Section("Spending Distribution") {
                        if expenses.isEmpty {
                            Text("No data to analyze").foregroundStyle(.secondary)
                        } else {
                            Chart {
                                ForEach(groupTransactions(), id: \.category) { data in
                                    SectorMark(
                                        angle: .value("Amount", data.total),
                                        innerRadius: .ratio(0.6),
                                        angularInset: 2
                                    )
                                    .foregroundStyle(by: .value("Category", data.category))
                                    .cornerRadius(6)
                                }
                            }
                            .frame(height: 240)
                            .padding(.vertical)
                        }
                    }
                    
                    // 2. Statistics List
                    Section("Category Totals") {
                        ForEach(groupTransactions(), id: \.category) { data in
                            HStack {
                                Text(data.category)
                                Spacer()
                                Text("$\(data.total, specifier: "%.2f")")
                                    .fontWeight(.semibold)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Insights")
        }
    }
    
    // Helper function to group data for the chart
    private func groupTransactions() -> [(category: String, total: Double)] {
        let grouped = Dictionary(grouping: expenses) { $0.category }
        return grouped.map { (category: $0.key, total: $0.value.reduce(0) { $0 + $1.amount }) }
            .sorted { $0.total > $1.total }
    }
}
