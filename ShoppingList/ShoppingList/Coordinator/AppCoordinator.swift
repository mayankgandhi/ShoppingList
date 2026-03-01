import Foundation

@Observable
@MainActor
final class AppCoordinator {
    var showAddSheet = false
    var showEditSheet = false
    var itemToEdit: ShoppingItem?

    func presentAddSheet() {
        showAddSheet = true
    }

    func dismissAddSheet() {
        showAddSheet = false
    }

    func presentEditSheet(for item: ShoppingItem) {
        itemToEdit = item
        showEditSheet = true
    }

    func dismissEditSheet() {
        itemToEdit = nil
        showEditSheet = false
    }

    func deleteItem(_ item: ShoppingItem, using vm: ShoppingListViewModel) {
        vm.deleteItem(item)
    }
}
