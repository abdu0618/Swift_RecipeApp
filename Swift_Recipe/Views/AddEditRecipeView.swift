//
//  AddEditRecipeView.swift
//  Swift_Recipe
//
//  Created by hafi on 2025-10-16.
//

import SwiftUI

struct AddEditRecipeView: View {
    @ObservedObject var recipeManager: RecipeManager
    var recipe: Recipe?
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var title = ""
    @State private var description = ""
    @State private var ingredients: [String] = []
    @State private var steps: [String] = []
    
    @State private var newIngredient = ""
    @State private var newStep = ""
    
    @State private var showError = false
    @State private var errorMessage = ""
    
    var isEditMode: Bool {
        recipe != nil
    }
    
    var body: some View {
        NavigationStack {
            Form {
                // Title Section
                Section {
                    TextField("Recipe Title", text: $title)
                        .font(.body)
                } header: {
                    Text("Title")
                }
                
                // Description Section
                Section {
                    TextField("Enter description", text: $description, axis: .vertical)
                        .lineLimit(3...6)
                        .font(.body)
                } header: {
                    Text("Description")
                }
                
                // Ingredients Section
                Section {
                    // Existing ingredients
                    ForEach(Array(ingredients.enumerated()), id: \.offset) { index, ingredient in
                        HStack(spacing: 12) {
                            Text("\(index + 1)")
                                .font(.headline)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .frame(width: 28, height: 28)
                                .background(Color.blue)
                                .clipShape(Circle())
                            
                            TextField("Ingredient", text: Binding(
                                get: { ingredient },
                                set: { newValue in
                                    ingredients[index] = newValue
                                }
                            ))
                        }
                    }
                    .onDelete(perform: deleteIngredient)
                    
                    // Add new ingredient
                    HStack {
                        TextField("Add ingredient", text: $newIngredient)
                        
                        Button(action: addIngredient) {
                            Image(systemName: "plus.circle.fill")
                                .foregroundColor(.blue)
                        }
                        .disabled(newIngredient.trimmingCharacters(in: .whitespaces).isEmpty)
                    }
                } header: {
                    Text("Ingredients")
                } footer: {
                    if ingredients.isEmpty {
                        Text("Add at least one ingredient")
                            .foregroundColor(.red)
                    }
                }
                
                // Steps Section
                Section {
                    // Existing steps
                    ForEach(Array(steps.enumerated()), id: \.offset) { index, step in
                        HStack(alignment: .top, spacing: 12) {
                            Text("\(index + 1)")
                                .font(.headline)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .frame(width: 28, height: 28)
                                .background(Color.blue)
                                .clipShape(Circle())
                                .padding(.top, 4)
                            
                            TextField("Step", text: Binding(
                                get: { step },
                                set: { newValue in
                                    steps[index] = newValue
                                }
                            ), axis: .vertical)
                            .lineLimit(2...4)
                        }
                    }
                    .onDelete(perform: deleteStep)
                    
                    // Add new step
                    HStack {
                        TextField("Add step", text: $newStep)
                        
                        Button(action: addStep) {
                            Image(systemName: "plus.circle.fill")
                                .foregroundColor(.blue)
                        }
                        .disabled(newStep.trimmingCharacters(in: .whitespaces).isEmpty)
                    }
                } header: {
                    Text("Instructions")
                } footer: {
                    if steps.isEmpty {
                        Text("Add at least one step")
                            .foregroundColor(.red)
                    }
                }
            }
            .navigationTitle(isEditMode ? "Edit Recipe" : "New Recipe")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveRecipe()
                    }
                    .fontWeight(.semibold)
                    .disabled(!isValidRecipe)
                }
            }
            .alert("Error", isPresented: $showError) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(errorMessage)
            }
            .onAppear {
                if let recipe = recipe {
                    title = recipe.title
                    description = recipe.description
                    ingredients = recipe.ingredients
                    steps = recipe.steps
                }
            }
        }
    }
    
    // MARK: - Computed Properties
    
    private var isValidRecipe: Bool {
        !title.trimmingCharacters(in: .whitespaces).isEmpty &&
        !description.trimmingCharacters(in: .whitespaces).isEmpty &&
        !ingredients.isEmpty &&
        !steps.isEmpty &&
        ingredients.allSatisfy { !$0.trimmingCharacters(in: .whitespaces).isEmpty } &&
        steps.allSatisfy { !$0.trimmingCharacters(in: .whitespaces).isEmpty }
    }
    
    // MARK: - Methods
    
    private func addIngredient() {
        let trimmed = newIngredient.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return }
        
        ingredients.append(trimmed)
        newIngredient = ""
    }
    
    private func addStep() {
        let trimmed = newStep.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return }
        
        steps.append(trimmed)
        newStep = ""
    }
    
    private func deleteIngredient(at offsets: IndexSet) {
        ingredients.remove(atOffsets: offsets)
    }
    
    private func deleteStep(at offsets: IndexSet) {
        steps.remove(atOffsets: offsets)
    }
    
    private func saveRecipe() {
        guard isValidRecipe else {
            errorMessage = "Please fill in all fields with valid data."
            showError = true
            return
        }
        
        // Filter out empty ingredients and steps
        let validIngredients = ingredients.filter { !$0.trimmingCharacters(in: .whitespaces).isEmpty }
        let validSteps = steps.filter { !$0.trimmingCharacters(in: .whitespaces).isEmpty }
        
        let newRecipe = Recipe(
            id: recipe?.id ?? UUID(),
            title: title.trimmingCharacters(in: .whitespaces),
            description: description.trimmingCharacters(in: .whitespaces),
            ingredients: validIngredients,
            steps: validSteps
        )
        
        if isEditMode {
            recipeManager.updateRecipe(newRecipe)
        } else {
            recipeManager.addRecipe(newRecipe)
        }
        
        dismiss()
    }
}

#Preview {
    AddEditRecipeView(recipeManager: RecipeManager(), recipe: nil)
}

