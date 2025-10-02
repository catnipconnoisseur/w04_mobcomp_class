//
//  W04_TiffanyApp.swift
//  W04_Tiffany
//
//  Created by student on 02/10/25.
//

import SwiftUI

@main
struct UCFlixApp: App {
    @StateObject private var store = MovieStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
                .tint(.ucflixRed)
        }
    }
}
