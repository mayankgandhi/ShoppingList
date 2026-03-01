import Foundation

enum ItemCategory: String, CaseIterable, Codable {
    case milk = "Milk"
    case vegetables = "Vegetables"
    case fruits = "Fruits"
    case breads = "Breads"
    case meats = "Meats"

    var displayName: String { rawValue }
}
