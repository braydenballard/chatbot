import SwiftUI
import Combine

final class AgentStore: ObservableObject {
    @Published private(set) var agents: [Agent] = []
    @Published var apiKey: String {
        didSet { KeychainHelper.save(apiKey) }
    }

    private var subscriptions: [UUID: AnyCancellable] = [:]

    private let plots: [CGPoint] = [
        CGPoint(x: 0.22, y: 0.34), CGPoint(x: 0.50, y: 0.28), CGPoint(x: 0.78, y: 0.36),
        CGPoint(x: 0.18, y: 0.64), CGPoint(x: 0.50, y: 0.72), CGPoint(x: 0.82, y: 0.66),
        CGPoint(x: 0.35, y: 0.86), CGPoint(x: 0.65, y: 0.86)
    ]

    init() {
        apiKey = KeychainHelper.read() ?? (ProcessInfo.processInfo.environment["OPENAI_API_KEY"] ?? "")
        seedDemoAgents()
    }

    private func seedDemoAgents() {
        let starters: [(name: String, role: String, color: Color)] = [
            ("Rowan", "You are Rowan, a sharp research assistant. Be concise and back up claims with brief reasoning.", .blue),
            ("Sable", "You are Sable, a pragmatic coding assistant. Answer with working code and short explanations.", .purple),
            ("Wren", "You are Wren, a friendly writing assistant. Be warm, clear, and creative.", .orange)
        ]
        for starter in starters {
            addAgent(name: starter.name, role: starter.role, accentColor: starter.color)
        }
    }

    func addAgent(name: String, role: String, accentColor: Color) {
        let plot = plots[agents.count % plots.count]
        let agent = Agent(
            name: name,
            role: role,
            accentColor: accentColor,
            homePosition: plot
        ) { [weak self] in self?.apiKey ?? "" }

        subscriptions[agent.id] = agent.objectWillChange.sink { [weak self] _ in
            self?.objectWillChange.send()
        }
        agents.append(agent)
    }

    func removeAgent(_ agent: Agent) {
        agents.removeAll { $0.id == agent.id }
        subscriptions[agent.id] = nil
    }
}
