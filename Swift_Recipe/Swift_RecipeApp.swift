//
//  Swift_RecipeApp.swift
//  Swift_Recipe
//
//  Created by hafi on 2025-10-16.
//

import SwiftUI

@main
struct Swift_RecipeApp: App {
    @StateObject private var recipeManager = RecipeManager()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(recipeManager)
        }
    }
}
