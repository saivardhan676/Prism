//
//  TransactionRow.swift
//  Prism
//
//  Created by Bachapally Sai Vardhan REDDY on 11/02/26.
//

import SwiftUI

struct TransactionRow: View {
    let transaction: Transaction
    
    var body: some View {
        HStack(spacing: 16) {
            // 1. Refracted Icon Design
            ZStack {
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(rowColor.opacity(0.15))
                    .frame(width: 52, height: 52)
                
                Image(systemName: iconName)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(rowColor)
            }
            
            // 2. Transaction Details
            VStack(alignment: .leading, spacing: 4) {
                Text(transaction.title)
                    .font(.system(.body, design: .rounded))
                    .fontWeight(.bold)
                
                Text(transaction.category)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(Color.secondary.opacity(0.1))
                    .clipShape(Capsule())
            }
            
            Spacer()
            
            // 3. Amount and Date
            VStack(alignment: .trailing, spacing: 4) {
                Text(amountString)
                    .font(.system(.body, design: .rounded))
                    .fontWeight(.bold)
                    .foregroundStyle(transaction.type == "Income" ? .green : .primary)
                
                Text(transaction.date.formatted(date: .abbreviated, time: .omitted))
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(Color.prism_Surface)
        )
        // This shadow adds the "Premium" feel seen in the generated screens
        .shadow(color: Color.black.opacity(0.03), radius: 10, x: 0, y: 5)
    }
    
    // MARK: - Helper Logic
    
    private var rowColor: Color {
        transaction.type == "Income" ? .green : .prism_Primary
    }
    
    private var iconName: String {
        switch transaction.category {
        case "Groceries": return "cart.fill"
        case "Tech": return "laptopcomputer"
        case "Salary": return "dollarsign.circle.fill"
        case "Dining": return "fork.knife"
        case "Travel": return "airplane"
        default: return "arrow.up.right.circle.fill"
        }
    }
    
    private var amountString: String {
        let prefix = transaction.type == "Income" ? "+" : "-"
        return "\(prefix) $\(String(format: "%.2f", transaction.amount))"
    }
}

#Preview {
    TransactionRow(transaction: Transaction(
        title: "Apple Store",
        amount: 1299.00,
        category: "Tech",
        type: "Expense"
    ))
    .padding()
    .background(Color.gray.opacity(0.1))
}
