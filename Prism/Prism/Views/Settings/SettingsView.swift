//
//  SettingsView.swift
//  Prism
//
//  Created by Bachapally Sai Vardhan REDDY on 11/02/26.
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("userName") private var userName = "User"
    @AppStorage("currencySymbol") private var currencySymbol = "USD ($)"
    
    let currencies = ["USD ($)", "EUR (€)", "GBP (£)", "JPY (¥)"]
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Profile") {
                    HStack(spacing: 15) {
                        Circle()
                            .fill(LinearGradient(colors: [.prismPrimary, .prismSecondary], startPoint: .topLeading, endPoint: .bottomTrailing))
                            .frame(width: 50, height: 50)
                            .overlay(Text(userName.prefix(1)).foregroundStyle(.white).bold())
                        
                        TextField("Your Name", text: $userName)
                            .font(.headline)
                    }
                }
                
                Section("Preferences") {
                    Picker("Currency", selection: $currencySymbol) {
                        ForEach(currencies, id: \.self) { Text($0) }
                    }
                    
                    NavigationLink("Notification Settings") {
                        Text("Notification settings coming soon...")
                    }
                }
                
                Section("About Prism") {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0 (Build 2026)")
                            .foregroundStyle(.secondary)
                    }
                    
                    Link("View Source Code", destination: URL(string: "https://github.com/yourusername/prism")!)
                }
            }
            .navigationTitle("Settings")
        }
    }
}
