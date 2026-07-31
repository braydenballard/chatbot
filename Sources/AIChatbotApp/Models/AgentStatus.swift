import SwiftUI

enum AgentStatus: String, Equatable {
    case idle
    case thinking
    case done
    case error

    var label: String {
        switch self {
        case .idle: return "Idle"
        case .thinking: return "Thinking…"
        case .done: return "Replied"
        case .error: return "Error"
        }
    }

    var badge: String {
        switch self {
        case .idle: return ""
        case .thinking: return "💭"
        case .done: return "✅"
        case .error: return "⚠️"
        }
    }

    var tintColor: Color {
        switch self {
        case .idle: return .gray
        case .thinking: return .yellow
        case .done: return .green
        case .error: return .red
        }
    }
}
