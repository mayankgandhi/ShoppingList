import Foundation
import SwiftData

@Model
final class ShoppingItem {
    var id: UUID
    var name: String
    var categoryRaw: String
    var isCompleted: Bool
    var createdAt: Date

    var category: ItemCategory {
        get { ItemCategory(rawValue: categoryRaw) ?? .vegetables }
        set { categoryRaw = newValue.rawValue }
    }

    init(
        id: UUID = UUID(),
        name: String,
        category: ItemCategory,
        isCompleted: Bool = false,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.categoryRaw = category.rawValue
        self.isCompleted = isCompleted
        self.createdAt = createdAt
    }
}
