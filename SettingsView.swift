//
//  SettingsView.swift
//  project2.0
//
//  Created by Qwerty on 08.12.2025.
//

import SwiftUI

struct SettingsView: View {
    var body: some View {
        ZStack {
            LinearGradient(colors: [.purple, .pink],
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
                .ignoresSafeArea()

            Text("Settings")
                .font(.largeTitle)
                .foregroundColor(.white)
        }
    }
}


