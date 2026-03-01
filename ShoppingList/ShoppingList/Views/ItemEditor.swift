import SwiftUI

struct ItemEditor: View {
    let viewModel: ItemEditorViewModel
    let existingItems: [(id: UUID, name: String, category: String)]
    let onSave: () -> Void

    var body: some View {
        Form {
            Section {
                TextField("Item name", text: Binding(
                    get: { viewModel.name },
                    set: { viewModel.name = $0 }
                ))
                .textContentType(.name)
                .autocorrectionDisabled()
                .submitLabel(viewModel.isEditMode ? .continue : .done)
                .onSubmit { performSubmit() }
            } header: {
                Text("Item")
            }

            Section {
                Picker("Category", selection: Binding(
                    get: { viewModel.category },
                    set: { viewModel.category = $0 }
                )) {
                    ForEach(ItemCategory.allCases, id: \.self) { cat in
                        Label {
                            Text(cat.displayName)
                        } icon: {
                            Image(systemName: cat.sfSymbolName)
                                .foregroundStyle(cat.color)
                        }
                        .tag(cat)
                    }
                }
                .pickerStyle(.menu)
            } header: {
                Text("Category")
            }
        }
        .listStyle(.insetGrouped)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button(viewModel.isEditMode ? "Save" : "Done") {
                    performSubmit()
                }
                .fontWeight(.semibold)
                .disabled(!viewModel.canSubmit)
            }
        }
        .alert("Validation", isPresented: Binding(
            get: { viewModel.showValidationAlert },
            set: { viewModel.showValidationAlert = $0 }
        )) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(viewModel.validationMessage)
        }
    }

    private func performSubmit() {
        if viewModel.submit(existingItems: existingItems) {
            onSave()
        }
    }
}
