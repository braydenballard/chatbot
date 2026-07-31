import SwiftUI

struct AddAgentSheet: View {
    @ObservedObject var store: AgentStore
    @Environment(\.dismiss) private var dismiss

    @State private var name: String = ""
    @State private var role: String = ""
    @State private var selectedColor: Color = .teal

    private let palette: [Color] = [.blue, .purple, .orange, .teal, .pink, .green, .red, .indigo]

    var body: some View {
        NavigationStack {
            Form {
                Section("Identity") {
                    TextField("Name", text: $name)
                }
                Section("Role / system prompt") {
                    TextEditor(text: $role)
                        .frame(minHeight: 100)
                }
                Section("Color") {
                    HStack {
                        ForEach(palette, id: \.self) { color in
                            Circle()
                                .fill(color)
                                .frame(width: 28, height: 28)
                                .overlay(
                                    Circle().stroke(Color.primary, lineWidth: selectedColor == color ? 2 : 0)
                                )
                                .onTapGesture { selectedColor = color }
                        }
                    }
                }
            }
            .navigationTitle("Recruit Agent")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        let trimmedRole = role.trimmingCharacters(in: .whitespacesAndNewlines)
                        store.addAgent(
                            name: name.trimmingCharacters(in: .whitespacesAndNewlines),
                            role: trimmedRole.isEmpty ? "You are a helpful assistant." : trimmedRole,
                            accentColor: selectedColor
                        )
                        dismiss()
                    }
                    .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
}
