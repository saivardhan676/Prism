//
//  DashboardView.swift
//  Prism
//
//  Created by Bachapally Sai Vardhan REDDY on 11/02/26.
//

import SwiftUI
import SwiftData
import Charts

struct DashboardView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Transaction.date, order: .reverse) private var transactions: [Transaction]
    @State private var showingAddSheet = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.prism_Background.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        // 1. Chart Section
                        VStack(alignment: .leading) {
                            Text("Activity Spectrum")
                                .font(.caption).bold().foregroundStyle(.secondary)
                                .padding(.leading)
                            
                            chartSection
                                .frame(height: 200)
                                .padding()
                                .background(RoundedRectangle(cornerRadius: 20).fill(Color(uiColor: .secondarySystemGroupedBackground)))
                        }
                        
                        // 2. Recent Transactions Section
                        VStack(alignment: .leading) {
                            Text("Recent Flows")
                                .font(.caption).bold().foregroundStyle(.secondary)
                                .padding(.leading)
                            
                            if transactions.isEmpty {
                                ContentUnavailableView("No Data", systemImage: "prism", description: Text("Start adding transactions to see the spectrum."))
                            } else {
                                ForEach(transactions.prefix(10)) { transaction in
                                    TransactionRow(transaction: transaction)
                                }
                                .onDelete(perform: deleteItems)
                            }
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Prism")
            .toolbar {
                Button { showingAddSheet.toggle() } label: {
                    Image(systemName: "plus.circle.fill")
                        .symbolRenderingMode(.hierarchical)
                        .foregroundStyle(Color.prism_Primary)
                        .font(.title2)
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddTransactionView()
            }
        }
    }
    
    private var chartSection: some View {
        VStack {
            if transactions.isEmpty {
                // Provide a placeholder so the chart doesn't crash on nil data
                ContentUnavailableView("No Data", systemImage: "chart.bar", description: Text("Add a transaction to see your flow."))
            } else {
                Chart {
                    ForEach(transactions) { item in
                        BarMark(
                            x: .value("Day", item.date, unit: .day),
                            y: .value("Amount", item.amount)
                        )
                        .foregroundStyle(by: .value("Category", item.category))
                        .cornerRadius(4)
                    }
                }
                // Ensure every possible category is mapped or use a default
                .chartForegroundStyleScale([
                    "Groceries": Color.prismPrimary,
                    "Tech": Color.prismSecondary,
                    "Salary": Color.green,
                    "Dining": Color.prismAccent,
                    "Travel": Color.blue,
                    "Misc": Color.gray,
                    "Rent": Color.yellow
                ])
            }
        }
    }
    
    private func deleteItems(offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(transactions[index])
        }
    }
}
