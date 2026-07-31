import SwiftUI

struct AgentChatSheet: View {
    @ObservedObject var agent: Agent
    @Environment(\.dismiss) private var dismiss
    @State private var input: String = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                header

                ScrollViewReader { scrollView in
                    ScrollView {
                        VStack(alignment: .leading, spacing: 10) {
                            ForEach(agent.messages) { message in
                                bubble(for: message)
                                    .id(message.id)
                            }
                        }
                        .padding()
                    }
                    .onChange(of: agent.messages.count) { _ in
                        if let last = agent.messages.last {
                            withAnimation { scrollView.scrollTo(last.id, anchor: .bottom) }
                        }
                    }
                }

                inputBar
            }
            .navigationTitle(agent.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }

    private var header: some View {
        HStack(spacing: 6) {
            if !agent.status.badge.isEmpty {
                Text(agent.status.badge)
            }
            Text(agent.status.label)
                .font(.caption)
                .foregroundColor(.secondary)
            Spacer()
        }
        .padding(.horizontal)
        .padding(.top, 8)
    }

    private func bubble(for message: ChatMessage) -> some View {
        HStack {
            if message.isUser {
                Spacer()
                Text(message.text)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            } else {
                Text(message.text)
                    .padding()
                    .background(agent.accentColor.opacity(0.18))
                    .cornerRadius(10)
                Spacer()
            }
        }
    }

    private var inputBar: some View {
        HStack {
            TextField("Message \(agent.name)…", text: $input)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            Button("Send") {
                let text = input
                input = ""
                agent.send(text)
            }
            .disabled(input.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
        .padding()
    }
}
