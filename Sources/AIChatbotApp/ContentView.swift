import SwiftUI
import Combine
import Alamofire

struct ChatMessage: Identifiable {
    let id = UUID()
    let text: String
    let isUser: Bool
}

class ChatViewModel: ObservableObject {
    @Published var messages: [ChatMessage] = []
    @Published var inputText: String = ""
    private let openAIAPIKey = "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"

    func sendMessage() {
        let userMessage = ChatMessage(text: inputText, isUser: true)
        messages.append(userMessage)
        let prompt = inputText
        inputText = ""

        // Call OpenAI API
        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(openAIAPIKey)",
            "Content-Type": "application/json"
        ]
        let parameters: [String: Any] = [
            "model": "gpt-3.5-turbo",
            "messages": [
                ["role": "user", "content": prompt]
            ]
        ]

        AF.request("https://api.openai.com/v1/chat/completions", method: .post, parameters: parameters, encoding: JSONEncoding.default, headers: headers)
            .validate()
            .responseDecodable(of: OpenAIResponse.self) { response in
                switch response.result {
                case .success(let value):
                    if let reply = value.choices.first?.message.content {
                        let botMessage = ChatMessage(text: reply, isUser: false)
                        DispatchQueue.main.async {
                            self.messages.append(botMessage)
                        }
                    }
                case .failure(let error):
                    let errorMessage = ChatMessage(text: "Error: \(error.localizedDescription)", isUser: false)
                    DispatchQueue.main.async {
                        self.messages.append(errorMessage)
                    }
                }
            }
    }
}

struct OpenAIResponse: Decodable {
    struct Choice: Decodable {
        struct Message: Decodable {
            let role: String
            let content: String
        }
        let message: Message
    }
    let choices: [Choice]
}

struct ChatView: View {
    @StateObject private var viewModel = ChatViewModel()

    var body: some View {
        VStack {
            ScrollViewReader { scrollView in
                ScrollView {
                    VStack(alignment: .leading, spacing: 10) {
                        ForEach(viewModel.messages) { message in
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
                                        .background(Color.gray.opacity(0.2))
                                        .cornerRadius(10)
                                    Spacer()
                                }
                            }
                            .id(message.id)
                        }
                    }
                    .padding()
                    .onReceive(viewModel.$messages) { _ in
                        if let last = viewModel.messages.last {
                            withAnimation {
                                scrollView.scrollTo(last.id, anchor: .bottom)
                            }
                        }
                    }
                }
            }
            HStack {
                TextField("Type your message...", text: $viewModel.inputText)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                Button("Send") {
                    viewModel.sendMessage()
                }
                .disabled(viewModel.inputText.isEmpty)
            }
            .padding()
        }
    }
}

struct ContentView: View {
    var body: some View {
        ChatView()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
