import SwiftUI
import GoogleSignIn

// 4.8: third-party SSO with no Sign in with Apple.
// 5.1.1(v): account creation with no in-app deletion path.
struct AuthView: View {
    var body: some View {
        VStack {
            Text("Sign in to continue")
            Button("Continue with Google") { signInWithGoogle() }
            Button("Create account") { createAccount(email: "", password: "") }
        }
    }

    func signInWithGoogle() {
        GIDSignIn.sharedInstance.signIn(withPresenting: UIApplication.shared.rootViewController!)
    }

    func createAccount(email: String, password: String) {
        // TODO: hook up the real backend
        URLSession.shared.dataTask(with: URL(string: "https://staging.example.com/signup")!).resume()
    }
}
