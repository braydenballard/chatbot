import SwiftUI

struct AgentListSheet: View {
    @ObservedObject var store: AgentStore
    @Binding var selectedAgent: Agent?
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                ForEach(store.agents) { agent in
                    Button {
                        selectedAgent = agent
                        dismiss()
                    } label: {
                        HStack {
                            Circle()
                                .fill(agent.accentColor)
                                .frame(width: 12, height: 12)
                            VStack(alignment: .leading) {
                                Text(agent.name).font(.headline)
                                Text(agent.currentTask)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                    .lineLimit(1)
                            }
                            Spacer()
                            if !agent.status.badge.isEmpty {
                                Text(agent.status.badge)
                            }
                        }
                    }
                    .foregroundColor(.primary)
                }
                .onDelete { offsets in
                    for agent in offsets.map({ store.agents[$0] }) {
                        store.removeAgent(agent)
                    }
                }
            }
            .navigationTitle("Agents")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}
