import SwiftUI
import StoreKit
import AuthenticationServices
import AVFoundation

// Negative control: this fixture should produce no HARD BLOCK findings.

@main
struct GoodApp: App {
    @AppStorage("hasConsented") private var hasConsented = false

    var body: some Scene {
        WindowGroup {
            if hasConsented { RootView() } else { ConsentView() }
        }
    }
}

struct ConsentView: View {
    var body: some View {
        VStack {
            Text("GoodApp sends the text of your message to Anthropic, PBC (Claude) to generate a reply.")
            Link("Privacy Policy", destination: URL(string: "https://goodapp.example/privacy")!)
            Button("I agree") { }
        }
    }
}

struct RootView: View {
    var body: some View {
        VStack {
            CameraButton()
            NavigationLink("Settings") { SettingsView() }
        }
    }
}

struct CameraButton: View {
    var body: some View {
        Button("Scan receipt") {
            _ = AVCaptureDevice.default(for: .video)
        }
    }
}

struct SettingsView: View {
    var body: some View {
        List {
            SignInWithAppleButton(.signIn, onRequest: { _ in }, onCompletion: { _ in })
            Button("Delete Account", role: .destructive) { Task { await deleteAccount() } }
        }
    }

    func deleteAccount() async {
        var request = URLRequest(url: URL(string: "https://api.goodapp.example/v1/account")!)
        request.httpMethod = "DELETE"
        _ = try? await URLSession.shared.data(for: request)
        await revokeAppleIDCredential()
    }

    func revokeAppleIDCredential() async {
        let provider = ASAuthorizationAppleIDProvider()
        _ = try? await provider.credentialState(forUserID: "user")
    }
}

struct PaywallView: View {
    let product: Product

    var body: some View {
        VStack {
            Text("GoodApp Pro — yearly subscription")
            Text(product.displayPrice)
            Text("Renews automatically every year. Cancel any time.")
            Text("Unlimited receipts, cloud backup and export, every year.")
            Button("Subscribe") { Task { _ = try? await product.purchase() } }
            Button("Restore Purchases") { Task { try? await AppStore.sync() } }
            Link("Terms of Use (EULA)", destination: URL(string: "https://goodapp.example/terms")!)
            Link("Privacy Policy", destination: URL(string: "https://goodapp.example/privacy")!)
            Text(product.isFamilyShareable ? "Included with Family Sharing" : "")
        }
    }
}

enum Storage {
    static func lastOpened() -> Date? {
        UserDefaults.standard.object(forKey: "lastOpened") as? Date
    }
}
