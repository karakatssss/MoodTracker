//
//  StatsView.swift
//  project2.0
//
//  Created by Qwerty on 08.12.2025.
//

import SwiftUI

struct StatsView: View {
    @EnvironmentObject var storage: MoodStorage

    var mostPopularMood: (emoji: String, count: Int)? {
        let grouped = Dictionary(grouping: storage.moods, by: { $0.emoji })
        let sorted = grouped.sorted { $0.value.count > $1.value.count }
        if let top = sorted.first {
            return (emoji: top.key, count: top.value.count)
        }
        return nil
    }

    var body: some View {
        ZStack {
            LinearGradient(colors: [.purple, .pink],
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
                .ignoresSafeArea()

            VStack(spacing: 30) {
                VStack(alignment: .leading) {
                    Text("Statistics").font(.title2).bold()
                    Text("Your emotional journey").opacity(0.8)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(
                    LinearGradient(colors: [.pink, .purple],
                                   startPoint: .topLeading,
                                   endPoint: .bottomTrailing)
                )

                if storage.moods.isEmpty {
                    VStack(spacing: 14) {
                        Image(systemName: "chart.bar.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                        Text("No statistics yet").foregroundColor(.gray)
                    }
                } else {
                    VStack(spacing: 16) {
                        Text("Most Common Mood").font(.headline)

                        if let mood = mostPopularMood {
                            Text(mood.emoji)
                                .font(.system(size: 60))

                            Text("Used \(mood.count) times")
                                .font(.title3)
                        }
                    }
                }

                Spacer()
            }
        }
    }
}
