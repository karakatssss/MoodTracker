//
//  AddMoodSheet.swift
//  project2.0
//
//  Created by Qwerty on 08.12.2025.
//

import SwiftUI

struct AddMoodSheet: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var storage: MoodStorage

    @State private var selectedMood: String = ""
    @State private var moodDescription: String = ""

    let moods = [
        "😊 Happy",
        "😢 Sad",
        "😡 Angry",
        "🤩 Excited",
        "😴 Tired",
        "😐 Neutral",
        "🥰 Loved",
        "😞 Disappointed"
    ]

    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 20) {

                Text("How do you feel?")
                    .font(.title2).bold()

                ScrollView {
                    VStack(spacing: 14) {
                        ForEach(moods, id: \.self) { mood in
                            MoodOptionRow(
                                title: mood,
                                isSelected: selectedMood == mood
                            ) {
                                selectedMood = mood
                            }
                        }
                    }
                }

                Text("Describe your mood")
                    .font(.headline)

                TextField("Optional note...", text: $moodDescription)
                    .textFieldStyle(RoundedBorderTextFieldStyle())

                Spacer()

                Button(action: {
                    let parts = selectedMood.split(separator: " ")
                    let emoji = String(parts[0])
                    let label = parts.dropFirst().joined(separator: " ")

                    storage.addMood(emoji: emoji, label: label, note: moodDescription)
                    dismiss()

                }) {
                    Text("Save Mood")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .foregroundColor(.white)
                        .background(selectedMood.isEmpty ? Color.gray : Color.purple)
                        .cornerRadius(12)
                }
                .disabled(selectedMood.isEmpty)
            }
            .padding()
            .navigationTitle("Add Mood")
            .navigationBarItems(trailing: Button("Close") { dismiss() })
        }
    }
}
