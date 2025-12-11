//
//  ContentView.swift
//  project2.0
//
//  Created by Qwerty on 08.12.2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Image(systemName: "house")
                    Text("Home")
                }

            StatsView()
                .tabItem {
                    Image(systemName: "chart.bar")
                    Text("Stats")
                }

            SettingsView()
                .tabItem {
                    Image(systemName: "person")
                    Text("Settings")
                }
        }
    }
}
