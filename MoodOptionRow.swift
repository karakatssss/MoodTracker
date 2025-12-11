//
//  MoodOptionRow.swift
//  project2.0
//
//  Created by Qwerty on 08.12.2025.
//

import SwiftUI

struct MoodOptionRow: View {
    let title: String
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        HStack {
            Text(title).font(.title3)
            Spacer()
            if isSelected {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.purple)
            }
        }
        .padding()
        .background(Color.white.opacity(0.15))
        .cornerRadius(12)
        .onTapGesture { onTap() }
    }
}


