import SwiftUI
import SwiftData

@main
struct ShoppingListApp: App {
    private let container: ModelContainer
    private let repository: ShoppingItemRepository
    private let viewModel: ShoppingListViewModel
    private let coordinator: AppCoordinator

    init() {
        let container = try! ModelContainer(for: ShoppingItem.self)
        self.container = container
        let repository = ShoppingItemRepository(modelContext: container.mainContext)
        self.repository = repository
        self.viewModel = ShoppingListViewModel(repository: repository)
        self.coordinator = AppCoordinator()
    }

    var body: some Scene {
        WindowGroup {
            ContentView(
                viewModel: viewModel,
                coordinator: coordinator,
                repository: repository
            )
        }
    }
}
