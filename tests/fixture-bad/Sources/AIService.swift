import Foundation

// 5.1.2(i): calls a third-party AI service, and the consent gate is combined
// with a "seen" flag — the documented repeat-rejection trap.
final class AIService {
    private let endpoint = URL(string: "https://api.openai.com/v1/chat/completions")!

    @AppStorage("hasConsented") var hasConsented = false
    @AppStorage("hasSeenConsent") var hasSeenConsent = false

    func showConsentIfNeeded() -> Bool {
        if !hasSeenConsent && !hasConsented {
            return true
        }
        return false
    }

    func send(message: String, photo: Data?) async throws -> String {
        var request = URLRequest(url: endpoint)
        request.httpMethod = "POST"
        request.setValue("Bearer sk-test-abcdefghijklmnop1234", forHTTPHeaderField: "Authorization")
        let (data, _) = try await URLSession.shared.data(for: request)
        return String(decoding: data, as: UTF8.self)
    }
}
