//
//  Mood.swift
//  project2.0
//
//  Created by Qwerty on 08.12.2025.
//

import Foundation

struct Mood: Identifiable, Codable {
    let id = UUID()
    let emoji: String
    let label: String
    let note: String
    let date: Date
}

