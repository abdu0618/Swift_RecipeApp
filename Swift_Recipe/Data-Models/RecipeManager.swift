//
//  RecipeManager.swift
//  Swift_Recipe
//
//  Created by hafi on 2025-10-16.
//

import SwiftUI
import Combine

class RecipeManager: ObservableObject {
    @Published var recipes: [Recipe]
    @Published var filterText: String = ""
    
    // Computed property for filtered recipes using filter higher-order function
    var filteredRecipes: [Recipe] {
        if filterText.isEmpty {
            return recipes
        }
        
        return recipes.filter { recipe in
            // Filter by title (case-insensitive)
            if recipe.title.localizedCaseInsensitiveContains(filterText) {
                return true
            }
            
            // Filter by description (case-insensitive)
            if recipe.description.localizedCaseInsensitiveContains(filterText) {
                return true
            }
            
            // Filter by ingredients (case-insensitive)
            let ingredientMatch = recipe.ingredients.filter { ingredient in
                ingredient.localizedCaseInsensitiveContains(filterText)
            }
            if !ingredientMatch.isEmpty {
                return true
            }
            
            // Filter by steps (case-insensitive)
            let stepMatch = recipe.steps.filter { step in
                step.localizedCaseInsensitiveContains(filterText)
            }
            if !stepMatch.isEmpty {
                return true
            }
            
            return false
        }
    }
    
    init() {
        self.recipes = Recipe.sampleRecipes
    }
    
    // MARK: - CRUD Operations
    
    /// Add a new recipe to the list
    func addRecipe(_ recipe: Recipe) {
        recipes.append(recipe)
    }
    
    /// Update an existing recipe
    func updateRecipe(_ recipe: Recipe) {
        if let index = recipes.firstIndex(where: { $0.id == recipe.id }) {
            recipes[index] = recipe
        }
    }
    
    /// Delete a recipe from the list
    func deleteRecipe(_ recipe: Recipe) {
        recipes.removeAll { $0.id == recipe.id }
    }
    
    /// Get a recipe by ID
    func getRecipe(by id: UUID) -> Recipe? {
        return recipes.first { $0.id == id }
    }
    
    /// Delete recipes at specified indices (for batch deletion)
    func deleteRecipes(at indices: IndexSet) {
        recipes.remove(atOffsets: indices)
    }
}
