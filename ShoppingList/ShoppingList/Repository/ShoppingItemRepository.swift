import Foundation
import SwiftData

@MainActor
final class ShoppingItemRepository: ShoppingItemRepositoryProtocol {
    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func fetchAll() -> [ShoppingItem] {
        let descriptor = FetchDescriptor<ShoppingItem>(
            sortBy: [SortDescriptor(\.createdAt, order: .reverse)]
        )
        return (try? modelContext.fetch(descriptor)) ?? []
    }

    @discardableResult
    func add(name: String, category: ItemCategory) -> ShoppingItem {
        let item = ShoppingItem(name: name, category: category)
        modelContext.insert(item)
        save()
        return item
    }

    func update(_ item: ShoppingItem, name: String, category: ItemCategory) {
        item.name = name
        item.category = category
        save()
    }

    func delete(_ item: ShoppingItem) {
        modelContext.delete(item)
        save()
    }

    func save() {
        try? modelContext.save()
    }
}
