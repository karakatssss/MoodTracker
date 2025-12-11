//
//  MoodStorage.swift
//  project2.0
//
//  Created by Qwerty on 08.12.2025.
//

import Foundation

class MoodStorage: ObservableObject {
    @Published var moods: [Mood] = [] {
        didSet { save() }
    }

    private let key = "saved_moods"

    init() {
        load()
    }

    func addMood(emoji: String, label: String, note: String) {
        let newMood = Mood(emoji: emoji, label: label, note: note, date: Date())
        moods.append(newMood)
    }

    private func save() {
        let encoder = JSONEncoder()
        if let data = try? encoder.encode(moods) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    private func load() {
        let decoder = JSONDecoder()
        if let data = UserDefaults.standard.data(forKey: key),
           let saved = try? decoder.decode([Mood].self, from: data) {
            moods = saved
        }
    }
}


