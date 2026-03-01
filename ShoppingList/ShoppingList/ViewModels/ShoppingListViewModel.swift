import Foundation

@Observable
@MainActor
final class ShoppingListViewModel {
    private let repository: ShoppingItemRepositoryProtocol

    private(set) var allItems: [ShoppingItem] = []
    var selectedCategories: Set<ItemCategory> = Set(ItemCategory.allCases)

    init(repository: ShoppingItemRepositoryProtocol) {
        self.repository = repository
        reload()
    }

    var filteredItems: [ShoppingItem] {
        if selectedCategories.isEmpty || selectedCategories.count == ItemCategory.allCases.count {
            return allItems
        }
        return allItems.filter { selectedCategories.contains($0.category) }
    }

    var toBuyItems: [ShoppingItem] {
        filteredItems.filter { !$0.isCompleted }
    }

    var purchasedItems: [ShoppingItem] {
        filteredItems.filter { $0.isCompleted }
    }

    var existingItemsForValidation: [(id: UUID, name: String, category: String)] {
        allItems.map { ($0.id, $0.name, $0.categoryRaw) }
    }

    func reload() {
        allItems = repository.fetchAll()
    }

    func toggleCategory(_ category: ItemCategory) {
        if selectedCategories.contains(category) {
            selectedCategories.remove(category)
        } else {
            selectedCategories.insert(category)
        }
    }

    func toggleCompleted(_ item: ShoppingItem) {
        item.isCompleted.toggle()
        repository.save()
        reload()
    }

    func deleteItem(_ item: ShoppingItem) {
        repository.delete(item)
        reload()
    }

}
