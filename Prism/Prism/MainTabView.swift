//
//  MainTabView.swift
//  Prism
//
//  Created by Bachapally Sai Vardhan REDDY on 11/02/26.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            DashboardView()
                .tabItem {
                    Label("Flow", systemImage: "chart.xyaxis.line")
                }
            
            InsightsView()
                .tabItem {
                    Label("Insights", systemImage: "chart.pie.fill")
                }
            
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
        }
        .tint(.prismPrimary)
    }
}
