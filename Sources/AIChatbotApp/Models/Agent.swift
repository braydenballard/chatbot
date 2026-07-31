import SwiftUI
import Alamofire

final class Agent: ObservableObject, Identifiable {
    let id = UUID()
    let name: String
    let role: String
    let accentColor: Color
    let homePosition: CGPoint

    @Published var position: CGPoint
    @Published var status: AgentStatus = .idle
    @Published var messages: [ChatMessage] = []
    @Published var currentTask: String = "Awaiting instructions"

    private let apiKeyProvider: () -> String
    private var generation = 0

    init(
        name: String,
        role: String,
        accentColor: Color,
        homePosition: CGPoint,
        apiKeyProvider: @escaping () -> String
    ) {
        self.name = name
        self.role = role
        self.accentColor = accentColor
        self.homePosition = homePosition
        self.position = homePosition
        self.apiKeyProvider = apiKeyProvider
    }

    func wander(within range: ClosedRange<CGFloat> = -0.06...0.06) {
        guard status == .idle else { return }
        let target = CGPoint(
            x: min(max(homePosition.x + CGFloat.random(in: range), 0.06), 0.94),
            y: min(max(homePosition.y + CGFloat.random(in: range), 0.20), 0.90)
        )
        withAnimation(.easeInOut(duration: 2.5)) {
            position = target
        }
    }

    func returnHome() {
        withAnimation(.easeInOut(duration: 1.0)) {
            position = homePosition
        }
    }

    func send(_ text: String) {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        generation += 1
        let thisGeneration = generation

        messages.append(ChatMessage(text: trimmed, isUser: true))
        currentTask = trimmed
        status = .thinking
        returnHome()

        let apiKey = apiKeyProvider()
        guard !apiKey.isEmpty else {
            messages.append(ChatMessage(text: "No OpenAI API key set. Add one from the Settings hut.", isUser: false))
            currentTask = "Missing API key"
            status = .error
            scheduleIdleReset(after: thisGeneration, delay: 8)
            return
        }

        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(apiKey)",
            "Content-Type": "application/json"
        ]

        var apiMessages: [[String: String]] = [["role": "system", "content": role]]
        apiMessages += messages.map { ["role": $0.isUser ? "user" : "assistant", "content": $0.text] }

        let parameters: [String: Any] = [
            "model": "gpt-3.5-turbo",
            "messages": apiMessages
        ]

        AF.request(
            "https://api.openai.com/v1/chat/completions",
            method: .post,
            parameters: parameters,
            encoding: JSONEncoding.default,
            headers: headers
        )
        .validate()
        .responseDecodable(of: OpenAIResponse.self) { [weak self] response in
            DispatchQueue.main.async {
                guard let self, self.generation == thisGeneration else { return }
                switch response.result {
                case .success(let value):
                    let reply = value.choices.first?.message.content
                        .trimmingCharacters(in: .whitespacesAndNewlines) ?? "…"
                    self.messages.append(ChatMessage(text: reply, isUser: false))
                    self.currentTask = reply
                    self.status = .done
                case .failure(let error):
                    self.messages.append(ChatMessage(text: "Error: \(error.localizedDescription)", isUser: false))
                    self.currentTask = "Failed: \(error.localizedDescription)"
                    self.status = .error
                }
                self.scheduleIdleReset(after: thisGeneration)
            }
        }
    }

    private func scheduleIdleReset(after generationToken: Int, delay: Double = 6) {
        DispatchQueue.main.asyncAfter(deadline: .now() + delay) { [weak self] in
            guard let self, self.generation == generationToken else { return }
            self.status = .idle
        }
    }
}
