//
//  ValidationService.swift
//  ShoppingList
//
//  Created by Mayank Gandhi on 27/02/26.
//

import Foundation

enum ValidationError: Error, Equatable {
    case emptyName
    case duplicateItem(name: String, category: String)
}

enum ValidationService {
    /// Validates item name and duplicate (name + category).
    /// - Parameters:
    ///   - name: Raw name (will be trimmed).
    ///   - category: Category raw value.
    ///   - existingItems: All existing items to check for duplicates.
    ///   - excludingId: When editing, the id of the item being edited (excluded from duplicate check).
    /// - Returns: Trimmed name on success.
    static func validate(
        name: String,
        category: String,
        existingItems: [(id: UUID, name: String, category: String)],
        excludingId: UUID? = nil
    ) -> Result<String, ValidationError> {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.isEmpty {
            return .failure(.emptyName)
        }
        let normalizedName = trimmed
        for item in existingItems {
            if let excluding = excludingId, item.id == excluding { continue }
            if item.name.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() == normalizedName.lowercased()
                && item.category == category {
                return .failure(.duplicateItem(name: normalizedName, category: category))
            }
        }
        return .success(normalizedName)
    }
}
