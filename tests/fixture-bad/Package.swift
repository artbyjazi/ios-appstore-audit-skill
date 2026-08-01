// swift-tools-version:5.9
// Deliberately non-compliant fixture. Do not copy this into a real app.
import PackageDescription

let package = Package(
    name: "BadApp",
    platforms: [.iOS(.v17)],
    dependencies: [
        .package(url: "https://github.com/Alamofire/Alamofire.git", from: "5.8.0"),
        .package(url: "https://github.com/firebase/firebase-ios-sdk.git", from: "10.0.0"),
        .package(url: "https://github.com/SDWebImage/SDWebImage.git", from: "5.0.0"),
    ],
    targets: [
        .target(name: "BadApp", dependencies: ["Alamofire", "SDWebImage", "FirebaseAnalytics"])
    ]
)
