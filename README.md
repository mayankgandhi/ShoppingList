# Shopping List App

A simple iOS shopping list application that lets you manage grocery items by category, mark them as purchased, and persist data between launches.

## Requirements

- **Xcode**: Latest version (Xcode 16.x or later recommended)
- **iOS**: 17.0+
- **Device**: iPhone

## How to Build and Run

1. Open the project in Xcode:
   ```bash
   open ShoppingList/ShoppingList.xcodeproj
   ```
   Or open `ShoppingList.xcodeproj` from Finder.

2. Select an iPhone simulator (e.g. iPhone 16) or a connected iPhone as the run destination.

3. Build the app: **Product → Build** (or press **⌘B**).

4. Run the app: **Product → Run** (or press **⌘R**).

## Tech Stack

- **SwiftUI** for the UI
- **SwiftData** for persistence (name, category, completion status)
- **iOS 17.0+** deployment target
- **iPhone** only

## Features

- Add items with name and category (Milk, Vegetables, Fruits, Breads, Meats)
- View items in “To buy” and “Purchased” sections
- Mark items as purchased/completed
- Edit item name and category (swipe left → Edit)
- Delete items (swipe left → Delete, with confirmation)
- Filter the list by one or more categories (multi-select chips)
- Empty state when there are no items
- Data persists between app launches

## Running Tests

1. In Xcode, select the **ShoppingListTests** scheme or ensure the test target is built with the app.
2. Run tests: **Product → Test** (or press **⌘U**).



https://github.com/user-attachments/assets/6432ca50-5e54-4cab-9bc1-218e5a9d684b




Unit tests cover validation (empty name, duplicates, same name different category, and edit exclusion).
