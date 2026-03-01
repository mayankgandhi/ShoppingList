import Foundation

protocol ShoppingItemRepositoryProtocol {
    func fetchAll() -> [ShoppingItem]
    @discardableResult
    func add(name: String, category: ItemCategory) -> ShoppingItem
    func update(_ item: ShoppingItem, name: String, category: ItemCategory)
    func delete(_ item: ShoppingItem)
    func save()
}
