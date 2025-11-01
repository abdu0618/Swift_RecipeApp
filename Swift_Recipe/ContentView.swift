//
//  ContentView.swift
//  Swift_Recipe
//
//  Created by hafi on 2025-10-16.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var recipeManager: RecipeManager
    @State private var showingAddRecipe = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Search/Filter Bar
                searchBarView
                
                // Recipe List
                recipeListView
            }
            .navigationTitle("Swift Recipe")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingAddRecipe = true
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                            .foregroundColor(.blue)
                    }
                }
            }
            .sheet(isPresented: $showingAddRecipe) {
                AddEditRecipeView(recipeManager: recipeManager, recipe: nil)
            }
        }
    }
    
    // MARK: - Search Bar View
    private var searchBarView: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.gray)
                    .padding(.leading, 8)
                
                TextField("Search recipes...", text: $recipeManager.filterText)
                    .textFieldStyle(.plain)
                    .font(.body)
                
                if !recipeManager.filterText.isEmpty {
                    Button(action: {
                        recipeManager.filterText = ""
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.gray)
                    }
                    .padding(.trailing, 8)
                }
            }
            .padding(.vertical, 10)
            .padding(.horizontal, 12)
            .background(Color(.systemGray6))
            .cornerRadius(10)
            .padding(.horizontal)
            
            Text("\(recipeManager.filteredRecipes.count) recipe(s) found")
                .font(.caption)
                .foregroundColor(.gray)
                .padding(.horizontal)
        }
        .padding(.vertical, 8)
        .background(Color(.systemBackground))
    }
    
    // MARK: - Recipe List View
    private var recipeListView: some View {
        Group {
            if recipeManager.filteredRecipes.isEmpty {
                emptyStateView
            } else {
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(recipeManager.filteredRecipes) { recipe in
                            NavigationLink(destination: RecipeDetailView(recipe: recipe, recipeManager: recipeManager)) {
                                RecipeRowView(recipe: recipe)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.vertical, 8)
                }
            }
        }
    }
    
    // MARK: - Empty State View
    private var emptyStateView: some View {
        VStack(spacing: 24) {
            Image(systemName: recipeManager.filterText.isEmpty ? "fork.knife" : "magnifyingglass")
                .font(.system(size: 70))
                .foregroundColor(.blue.opacity(0.5))
                .padding(.top, 60)
            
            VStack(spacing: 12) {
                Text(recipeManager.filterText.isEmpty ? "No Recipes Yet" : "No recipes found")
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Text(recipeManager.filterText.isEmpty 
                     ? "Tap the + button to add your first recipe!"
                     : "Try a different search term")
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
            
            if recipeManager.filterText.isEmpty {
                Button(action: { showingAddRecipe = true }) {
                    HStack {
                        Image(systemName: "plus.circle.fill")
                        Text("Add Your First Recipe")
                            .fontWeight(.semibold)
                    }
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(12)
                    .shadow(color: .blue.opacity(0.3), radius: 8, x: 0, y: 4)
                }
                .padding(.top, 20)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }
    
    // MARK: - Helper Methods
    
    func deleteRecipes(at offsets: IndexSet) {
        let recipesToDelete = offsets.map { recipeManager.filteredRecipes[$0] }
        for recipe in recipesToDelete {
            recipeManager.deleteRecipe(recipe)
        }
    }
}

// MARK: - Recipe Row View
struct RecipeRowView: View {
    let recipe: Recipe
    
    var body: some View {
        HStack(spacing: 16) {
            // Recipe icon
            Image(systemName: "fork.knife.circle.fill")
                .foregroundColor(.blue)
                .font(.title2)
                .frame(width: 40)
            
            // Recipe info
            VStack(alignment: .leading, spacing: 6) {
                Text(recipe.title)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Text(recipe.description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
                
                // Ingredients and steps count
                HStack(spacing: 12) {
                    Label("\(recipe.ingredients.count)", systemImage: "list.bullet")
                        .font(.caption)
                        .foregroundColor(.blue)
                    
                    Label("\(recipe.steps.count) steps", systemImage: "number")
                        .font(.caption)
                        .foregroundColor(.blue)
                }
            }
            
            Spacer()
            
            // Navigation chevron
            Image(systemName: "chevron.right")
                .foregroundColor(.secondary)
                .font(.caption)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .padding(.horizontal)
        .padding(.vertical, 4)
    }
}

// MARK: - Preview
#Preview {
    ContentView()
        .environmentObject(RecipeManager())
}
