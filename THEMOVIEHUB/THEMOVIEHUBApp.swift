//
//  THEMOVIEHUBApp.swift
//  THEMOVIEHUB
//
//  Created by Abhishek Singh Chouhan on 20/08/25.
//

import SwiftUI
import SwiftData

@main
struct THEMOVIEHUBApp: App {
//    var sharedModelContainer: ModelContainer = {
//        let schema = Schema([
//            Item.self,
//        ])
//        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
//
//        do {
//            return try ModelContainer(for: schema, configurations: [modelConfiguration])
//        } catch {
//            fatalError("Could not create ModelContainer: \(error)")
//        }
//    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for:FavouriteMovie.self)
    }
}
