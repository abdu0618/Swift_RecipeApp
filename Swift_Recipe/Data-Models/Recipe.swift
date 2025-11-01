//
//  Recipe.swift
//  Swift_Recipe
//
//  Created by hafi on 2025-10-16.
//

import SwiftUI

struct Recipe: Identifiable, Codable {
    var id = UUID()
    var title: String
    var description: String
    var ingredients: [String]
    var steps: [String]
    
    // Sample data for demonstration - Recipes inspired by The Spruce Eats
    static var sampleRecipes: [Recipe] = [
        Recipe(
            title: "Country Breakfast Skillet",
            description: "A hearty breakfast skillet loaded with eggs, potatoes, bacon, and vegetables. Perfect for a weekend brunch or a filling morning meal.",
            ingredients: [
                "4 slices bacon, chopped",
                "2 tbsp unsalted butter",
                "2 cups frozen hash brown potatoes, thawed",
                "1 medium onion, diced",
                "1 bell pepper, diced",
                "1 clove garlic, minced",
                "4 large eggs",
                "1/2 cup cheddar cheese, shredded",
                "2 green onions, sliced",
                "Salt and black pepper, to taste"
            ],
            steps: [
                "Cook bacon in a large skillet over medium heat until crispy, about 5-7 minutes.",
                "Remove bacon and set aside, leaving drippings in the pan.",
                "Add butter to the pan and melt.",
                "Add hash brown potatoes and cook until golden brown, about 8-10 minutes.",
                "Add onion and bell pepper, cook until softened, about 5 minutes.",
                "Add garlic and cook for 1 minute more.",
                "Create 4 wells in the potato mixture and crack an egg into each well.",
                "Cover and cook until eggs are set to your preference, about 3-5 minutes.",
                "Top with cheddar cheese, cooked bacon, and green onions.",
                "Season with salt and pepper before serving."
            ]
        ),
        Recipe(
            title: "Ultimate Vegetarian Burrito",
            description: "A hearty, protein-packed vegetarian burrito filled with black beans, rice, vegetables, and avocado. A complete meal wrapped in a warm tortilla.",
            ingredients: [
                "4 large flour tortillas",
                "1 can black beans, drained and rinsed",
                "2 cups cooked brown rice",
                "1 red bell pepper, diced",
                "1 cup corn kernels",
                "1/2 cup red onion, diced",
                "1 tbsp olive oil",
                "1 tsp ground cumin",
                "1 tsp chili powder",
                "1 avocado, sliced",
                "1/2 cup sour cream",
                "1 cup shredded Monterey Jack cheese",
                "Fresh cilantro, chopped",
                "Lime wedges for serving"
            ],
            steps: [
                "Heat olive oil in a large skillet over medium heat.",
                "Add bell pepper and onion, cook until softened, about 5 minutes.",
                "Add corn, black beans, cumin, and chili powder. Cook for 3 minutes.",
                "Stir in cooked rice and cook until heated through, about 2 minutes.",
                "Warm tortillas in a dry skillet or microwave until pliable.",
                "Place tortilla flat and add a generous portion of the rice mixture.",
                "Top with cheese, avocado slices, sour cream, and cilantro.",
                "Fold in the sides of the tortilla and roll tightly.",
                "Serve immediately with lime wedges on the side."
            ]
        ),
        Recipe(
            title: "Classic Italian Spaghetti Carbonara",
            description: "Authentic Roman pasta dish with crispy bacon, eggs, and Pecorino Romano cheese. Rich and creamy without any cream!",
            ingredients: [
                "1 lb spaghetti",
                "8 oz pancetta or bacon, diced",
                "4 large eggs",
                "1 cup Pecorino Romano cheese, grated",
                "4 cloves garlic, minced",
                "Black pepper, freshly ground",
                "Salt, to taste",
                "Fresh parsley, chopped for garnish"
            ],
            steps: [
                "Bring a large pot of salted water to a boil.",
                "Cook spaghetti according to package directions until al dente, reserving 1 cup pasta water.",
                "Meanwhile, cook pancetta in a large skillet over medium heat until crispy, about 8 minutes.",
                "Add garlic to the skillet and cook for 1 minute, being careful not to burn.",
                "In a bowl, whisk together eggs and 3/4 cup of Pecorino Romano cheese.",
                "Add cooked pasta and hot bacon/grease to the egg mixture, tossing quickly.",
                "Add reserved pasta water gradually to create a creamy sauce, about 1/4 cup at a time.",
                "Season generously with black pepper and salt.",
                "Garnish with remaining cheese and fresh parsley before serving."
            ]
        ),
        Recipe(
            title: "Grilled Salmon with Lemon Dill Sauce",
            description: "Tender, flaky grilled salmon topped with a refreshing lemon-dill sauce. A healthy and elegant dinner that comes together in under 30 minutes.",
            ingredients: [
                "4 salmon fillets, skin-on",
                "2 tbsp olive oil",
                "1 lemon, juiced",
                "1/4 cup fresh dill, chopped",
                "2 tbsp mayonnaise",
                "1 tbsp Dijon mustard",
                "1 tsp lemon zest",
                "2 cloves garlic, minced",
                "Salt and pepper, to taste",
                "Lemon wedges for serving"
            ],
            steps: [
                "Preheat grill to medium-high heat (about 400°F).",
                "Brush salmon fillets with olive oil and season with salt and pepper.",
                "Place salmon skin-side up on the grill and cook for 4-5 minutes.",
                "Flip salmon and cook for another 4-6 minutes, until fish flakes easily.",
                "While salmon cooks, prepare the sauce: combine dill, mayonnaise, mustard, lemon juice, zest, and garlic in a small bowl.",
                "Season sauce with salt and pepper, mix well.",
                "Remove salmon from grill and let rest for 2 minutes.",
                "Serve salmon topped with the lemon-dill sauce and lemon wedges."
            ]
        ),
        Recipe(
            title: "Crockpot French Toast",
            description: "Set it and forget it! This overnight French toast casserole made in a slow cooker is perfect for feeding a crowd at breakfast or brunch.",
            ingredients: [
                "1 loaf French bread, cubed",
                "8 large eggs",
                "2 cups whole milk",
                "1 cup heavy cream",
                "1/2 cup granulated sugar",
                "2 tsp vanilla extract",
                "1 tsp ground cinnamon",
                "1/2 tsp nutmeg",
                "1/4 tsp salt",
                "1/2 cup butter, melted",
                "Maple syrup, for serving",
                "Powdered sugar, for dusting"
            ],
            steps: [
                "Place cubed French bread in a greased 6-quart slow cooker.",
                "In a large bowl, whisk together eggs, milk, cream, sugar, vanilla, cinnamon, nutmeg, and salt until well combined.",
                "Pour the egg mixture evenly over the bread cubes.",
                "Press down lightly with a spatula to ensure bread is soaked.",
                "Cover and cook on LOW for 6-8 hours or on HIGH for 3-4 hours, until set.",
                "Drizzle melted butter over the top before serving.",
                "Serve with maple syrup and a dusting of powdered sugar.",
                "Enjoy warm with fresh berries if desired."
            ]
        )
    ]
}
