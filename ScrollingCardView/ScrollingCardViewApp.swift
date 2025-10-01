//
//  ScrollingCardViewApp.swift
//  ScrollingCardView
//
//  Created by Shuhei Kinugasa on 2025/10/01.
//

import SwiftUI

@main
struct ScrollingCardViewApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
