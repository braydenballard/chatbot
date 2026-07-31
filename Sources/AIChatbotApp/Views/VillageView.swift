import SwiftUI
import Combine

struct VillageView: View {
    @StateObject private var store = AgentStore()
    @State private var selectedAgent: Agent?
    @State private var showAddAgent = false
    @State private var showSettings = false
    @State private var showAgentList = false

    private let wanderTimer = Timer.publish(every: 4, on: .main, in: .common).autoconnect()

    private var activeCount: Int {
        store.agents.filter { $0.status == .thinking }.count
    }

    private var messageCount: Int {
        store.agents.reduce(0) { $0 + $1.messages.count }
    }

    var body: some View {
        GeometryReader { geo in
            ZStack {
                VillageBackground(agents: store.agents)

                ForEach(store.agents) { agent in
                    AgentSpriteView(agent: agent)
                        .position(
                            x: agent.position.x * geo.size.width,
                            y: agent.position.y * geo.size.height
                        )
                        .onTapGesture { selectedAgent = agent }
                }

                VStack(spacing: 8) {
                    TopStatBar(agentCount: store.agents.count, activeCount: activeCount, messageCount: messageCount)
                        .padding(.top, 50)

                    HStack(alignment: .top) {
                        Spacer()
                        QuestLogPanel(agents: store.agents)
                    }

                    Spacer()

                    BottomActionBar(
                        onAddAgent: { showAddAgent = true },
                        onShowAgents: { showAgentList = true },
                        onShowSettings: { showSettings = true }
                    )
                }
            }
        }
        .ignoresSafeArea()
        .onReceive(wanderTimer) { _ in
            for agent in store.agents { agent.wander() }
        }
        .sheet(item: $selectedAgent) { agent in
            AgentChatSheet(agent: agent)
        }
        .sheet(isPresented: $showAddAgent) {
            AddAgentSheet(store: store)
        }
        .sheet(isPresented: $showSettings) {
            SettingsSheet(store: store)
        }
        .sheet(isPresented: $showAgentList) {
            AgentListSheet(store: store, selectedAgent: $selectedAgent)
        }
    }
}
