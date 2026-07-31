import SwiftUI
import Foundation

struct AgentSpriteView: View {
    @ObservedObject var agent: Agent

    private var phaseOffset: Double {
        Double(agent.id.hashValue % 1000) / 1000.0 * .pi * 2
    }

    var body: some View {
        TimelineView(.animation) { timeline in
            let t = timeline.date.timeIntervalSinceReferenceDate
            let bob = agent.status == .idle ? sin(t * 1.6 + phaseOffset) * 1.5 : sin(t * 4 + phaseOffset) * 1.0

            VStack(spacing: 2) {
                Text(agent.status.badge)
                    .font(.system(size: 14))
                    .opacity(agent.status == .idle ? 0 : 1)
                    .frame(height: 16)
                    .animation(.easeInOut(duration: 0.3), value: agent.status)

                ZStack {
                    Capsule()
                        .fill(Color.black.opacity(0.22))
                        .frame(width: 22, height: 8)
                        .offset(y: 15)

                    VStack(spacing: 0) {
                        Circle()
                            .fill(Color(red: 0.96, green: 0.80, blue: 0.65))
                            .frame(width: 13, height: 13)
                        RoundedRectangle(cornerRadius: 4)
                            .fill(agent.accentColor)
                            .frame(width: 17, height: 15)
                    }
                    .offset(y: bob)
                }
                .frame(height: 32)

                Text(agent.name)
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .padding(.horizontal, 5)
                    .padding(.vertical, 1)
                    .background(Color.black.opacity(0.55))
                    .foregroundColor(.white)
                    .clipShape(Capsule())
            }
            .contentShape(Rectangle())
        }
    }
}
