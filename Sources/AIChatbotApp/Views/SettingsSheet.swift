import SwiftUI

struct SettingsSheet: View {
    @ObservedObject var store: AgentStore
    @Environment(\.dismiss) private var dismiss
    @State private var keyDraft: String = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("OpenAI API key") {
                    SecureField("sk-...", text: $keyDraft)
                    Text("Stored in the iOS Keychain. It's only sent to OpenAI when an agent replies.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        store.apiKey = keyDraft.trimmingCharacters(in: .whitespacesAndNewlines)
                        dismiss()
                    }
                }
            }
            .onAppear { keyDraft = store.apiKey }
        }
    }
}
