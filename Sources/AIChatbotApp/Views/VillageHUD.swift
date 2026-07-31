import SwiftUI

struct TopStatBar: View {
    let agentCount: Int
    let activeCount: Int
    let messageCount: Int

    var body: some View {
        HStack(spacing: 14) {
            stat("🧑‍🤝‍🧑", "\(agentCount)")
            stat("⚡️", "\(activeCount)")
            stat("💬", "\(messageCount)")
            Spacer()
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(Color.black.opacity(0.55))
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .foregroundColor(.white)
        .font(.system(size: 13, weight: .semibold, design: .monospaced))
        .padding(.horizontal)
    }

    private func stat(_ icon: String, _ value: String) -> some View {
        HStack(spacing: 4) {
            Text(icon)
            Text(value)
        }
    }
}

struct QuestLogPanel: View {
    let agents: [Agent]

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("AGENT TASKS")
                .font(.system(size: 10, weight: .bold, design: .monospaced))
                .foregroundColor(.white.opacity(0.7))

            ForEach(agents) { agent in
                HStack(spacing: 6) {
                    Text(agent.status.badge.isEmpty ? "💤" : agent.status.badge)
                        .font(.system(size: 11))
                    Text(agent.name)
                        .font(.system(size: 11, weight: .bold, design: .monospaced))
                        .foregroundColor(.white)
                    Text(agent.currentTask)
                        .font(.system(size: 10, design: .monospaced))
                        .foregroundColor(.white.opacity(0.75))
                        .lineLimit(1)
                }
            }
        }
        .padding(10)
        .frame(maxWidth: 210, alignment: .leading)
        .background(Color.black.opacity(0.55))
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .padding(.trailing)
    }
}

struct BottomActionBar: View {
    let onAddAgent: () -> Void
    let onShowAgents: () -> Void
    let onShowSettings: () -> Void

    var body: some View {
        HStack(spacing: 18) {
            actionButton(icon: "person.badge.plus", label: "Recruit", action: onAddAgent)
            actionButton(icon: "person.2.fill", label: "Agents", action: onShowAgents)
            actionButton(icon: "gearshape.fill", label: "Settings", action: onShowSettings)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(Color.black.opacity(0.6))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .padding(.bottom, 10)
    }

    private func actionButton(icon: String, label: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(spacing: 2) {
                Image(systemName: icon)
                    .font(.system(size: 18))
                Text(label)
                    .font(.system(size: 9, weight: .semibold, design: .monospaced))
            }
            .foregroundColor(.white)
        }
    }
}
