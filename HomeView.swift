//
//  HomeView.swift
//  project2.0
//
//  Created by Qwerty on 08.12.2025.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var storage: MoodStorage
    @State private var showAddMood = false

    var body: some View {
        ZStack(alignment: .bottomTrailing) {

            LinearGradient(colors: [Color.purple, Color.pink],
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
                .ignoresSafeArea()

            VStack(spacing: 20) {

                // Header
                VStack(alignment: .leading, spacing: 4) {
                    Text("Mood Tracker").font(.title2).bold()
                    Text("How are you feeling today?").opacity(0.8)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(
                    LinearGradient(colors: [.pink, .purple],
                                   startPoint: .topLeading,
                                   endPoint: .bottomTrailing)
                )

                if storage.moods.isEmpty {
                    Spacer()
                    VStack(spacing: 12) {
                        Text("😊").font(.system(size: 60))
                        Text("No entries yet").foregroundColor(.gray)
                        Text("Tap + to add your first mood")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    Spacer()
                } else {
                    List(storage.moods.sorted(by: { $0.date > $1.date })) { mood in
                        HStack {
                            Text(mood.emoji).font(.largeTitle)

                            VStack(alignment: .leading) {
                                Text(mood.label).font(.headline)
                                if !mood.note.isEmpty {
                                    Text(mood.note).font(.subheadline).opacity(0.7)
                                }
                            }

                            Spacer()

                            Text(mood.date.formatted(date: .abbreviated, time: .shortened))
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
                    .scrollContentBackground(.hidden)
                }
            }

            // Floating button (+)
            Button(action: { showAddMood.toggle() }) {
                Image(systemName: "plus")
                    .foregroundColor(.white)
                    .font(.system(size: 24))
                    .frame(width: 60, height: 60)
                    .background(Color.purple)
                    .clipShape(Circle())
                    .shadow(radius: 8)
            }
            .padding()
            .sheet(isPresented: $showAddMood) {
                AddMoodSheet()
            }
        }
    }
}
