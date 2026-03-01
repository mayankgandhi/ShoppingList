import SwiftUI
import SwiftData

struct ContentView: View {

    let viewModel: ShoppingListViewModel
    let coordinator: AppCoordinator
    let repository: ShoppingItemRepositoryProtocol

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                categoryFilterView
                listContent
            }
            .navigationTitle("Shopping List")
            .toolbarTitleDisplayMode(.inlineLarge)
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        coordinator.presentAddSheet()
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: Binding(
                get: { coordinator.showEditSheet },
                set: { coordinator.showEditSheet = $0 }
            )) {
                if let item = coordinator.itemToEdit {
                    EditItemSheet(
                        viewModel: ItemEditorViewModel(repository: repository, item: item),
                        existingItems: viewModel.existingItemsForValidation,
                        onDismiss: {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                coordinator.dismissEditSheet()
                                viewModel.reload()
                            }
                        }
                    )
                }
            }
            .sheet(isPresented: Binding(
                get: { coordinator.showAddSheet },
                set: { coordinator.showAddSheet = $0 }
            )) {
                NavigationStack {
                    ItemEditor(
                        viewModel: ItemEditorViewModel(repository: repository),
                        existingItems: viewModel.existingItemsForValidation,
                        onSave: {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                coordinator.dismissAddSheet()
                                viewModel.reload()
                            }
                        }
                    )
                    .navigationTitle("New Item")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Cancel") {
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    coordinator.dismissAddSheet()
                                }
                            }
                        }
                    }
                }
            }
        }
        .onAppear {
            viewModel.reload()
        }
    }

    private var categoryFilterView: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Filter by category")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .padding(.leading)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(ItemCategory.allCases, id: \.self) { category in
                        CategoryFilterChip(
                            category: category,
                            isSelected: viewModel.selectedCategories.contains(category),
                            onTap: { viewModel.toggleCategory(category) }
                        )
                    }
                }
                .padding(.horizontal, 4)
                .padding(.horizontal)
            }
        }
        .padding(.vertical, 8)
    }

    private var listContent: some View {
        Group {
            if viewModel.filteredItems.isEmpty {
                emptyStateView
            } else {
                List {
                    if !viewModel.toBuyItems.isEmpty {
                        Section("To buy") {
                            ForEach(viewModel.toBuyItems, id: \.id) { item in
                                ItemRowView(
                                    item: item,
                                    onToggleComplete: { viewModel.toggleCompleted(item) },
                                    onEdit: { coordinator.presentEditSheet(for: item) },
                                    onDelete: { coordinator.deleteItem(item, using: viewModel) }
                                )
                            }
                        }
                    }
                    if !viewModel.purchasedItems.isEmpty {
                        Section("Purchased") {
                            ForEach(viewModel.purchasedItems, id: \.id) { item in
                                ItemRowView(
                                    item: item,
                                    onToggleComplete: { viewModel.toggleCompleted(item) },
                                    onEdit: { coordinator.presentEditSheet(for: item) },
                                    onDelete: { coordinator.deleteItem(item, using: viewModel) }
                                )
                            }
                        }
                    }
                }
                .listStyle(.insetGrouped)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var emptyStateView: some View {
        ContentUnavailableView(
            "No items yet",
            systemImage: "cart",
            description: Text("Tap + to add your first item.")
        )
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    let container = try! ModelContainer(for: ShoppingItem.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    let repository = ShoppingItemRepository(modelContext: container.mainContext)
    ContentView(
        viewModel: ShoppingListViewModel(repository: repository),
        coordinator: AppCoordinator(),
        repository: repository
    )
}
