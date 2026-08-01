import SwiftUI
import StoreKit

// 3.1.2: hardcoded price, no Restore Purchases, no Terms/Privacy links,
// no duration or auto-renewal wording, no Family Sharing handling.
struct Paywall: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Go Pro")
            Text("$9.99 / month")
            Button("Subscribe") { Task { await buy() } }
        }
    }

    func buy() async {
        guard let product = try? await Product.products(for: ["com.example.badapp.pro"]).first else { return }
        _ = try? await product.purchase()
    }
}
