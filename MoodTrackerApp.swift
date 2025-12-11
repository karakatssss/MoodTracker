//
//  MoodTrackerApp.swift
//  project2.0
//
//  Created by Qwerty on 08.12.2025.
//

import SwiftUI

@main
struct MoodTrackerApp: App {
    @StateObject var storage = MoodStorage()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(storage)
        }
    }
}



