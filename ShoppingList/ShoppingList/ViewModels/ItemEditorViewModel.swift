import Foundation

@Observable
@MainActor
final class ItemEditorViewModel {
    private let repository: ShoppingItemRepositoryProtocol
    private let item: ShoppingItem?

    var name: String = ""
    var category: ItemCategory = .vegetables
    var showValidationAlert = false
    var validationMessage = ""

    var isEditMode: Bool { item != nil }
    var canSubmit: Bool { !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }

    init(repository: ShoppingItemRepositoryProtocol, item: ShoppingItem? = nil) {
        self.repository = repository
        self.item = item
        if let item {
            name = item.name
            category = item.category
        }
    }

    func submit(existingItems: [(id: UUID, name: String, category: String)]) -> Bool {
        let excludingId = item?.id
        let result = ValidationService.validate(
            name: name,
            category: category.rawValue,
            existingItems: existingItems,
            excludingId: excludingId
        )
        switch result {
        case .success(let trimmedName):
            if let item {
                repository.update(item, name: trimmedName, category: category)
            } else {
                repository.add(name: trimmedName, category: category)
                name = ""
                category = .vegetables
            }
            return true
        case .failure(let error):
            switch error {
            case .emptyName:
                validationMessage = "Please enter an item name."
            case .duplicateItem(let name, let category):
                validationMessage = "An item \"\(name)\" in \(category) already exists."
            }
            showValidationAlert = true
            return false
        }
    }
}
