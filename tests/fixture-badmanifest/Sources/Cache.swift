import Foundation

// Minimal fixture: the manifest exists but declares a reason code that belongs
// to a different category (ITMS-91055), which is the common real-world mistake.
enum Cache {
    static func flag() -> Bool {
        UserDefaults.standard.bool(forKey: "flag")
    }
}
