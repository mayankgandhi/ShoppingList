import SwiftUI

struct EditItemSheet: View {
    @Environment(\.dismiss) private var dismiss

    let viewModel: ItemEditorViewModel
    let existingItems: [(id: UUID, name: String, category: String)]
    let onDismiss: () -> Void

    var body: some View {
        NavigationStack {
            ItemEditor(
                viewModel: viewModel,
                existingItems: existingItems,
                onSave: {
                    onDismiss()
                    withAnimation(.easeInOut(duration: 0.3)) {
                        dismiss()
                    }
                }
            )
            .navigationTitle("Edit Item")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        onDismiss()
                        withAnimation(.easeInOut(duration: 0.3)) {
                            dismiss()
                        }
                    }
                }
            }
        }
    }
}
