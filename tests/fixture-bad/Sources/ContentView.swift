import SwiftUI
import WebKit
import AVFoundation

// 4.2: the whole app is a webview wrapper.
// 2.1: placeholder copy shipped.
// 2.3.10: reference to another marketplace.
struct ContentView: View {
    var body: some View {
        VStack {
            WebView(url: URL(string: "https://example.com")!)
            Text("Lorem ipsum dolor sit amet — coming soon")
            Text("Also available on Google Play")
            // 5.1.1: camera used, and the purpose string is boilerplate.
            Button("Scan") { _ = AVCaptureDevice.default(for: .video) }
        }
    }
}

struct WebView: UIViewRepresentable {
    let url: URL
    func makeUIView(context: Context) -> WKWebView { WKWebView() }
    func updateUIView(_ view: WKWebView, context: Context) { view.load(URLRequest(url: url)) }
}
