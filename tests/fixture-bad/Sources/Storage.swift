import Foundation

// Required-reason APIs used with no PrivacyInfo.xcprivacy in the project.
enum Storage {
    static func lastOpened() -> Date? {
        UserDefaults.standard.object(forKey: "lastOpened") as? Date
    }

    static func cacheAge(at url: URL) throws -> Date? {
        let attrs = try FileManager.default.attributesOfItem(atPath: url.path)
        return attrs[.creationDate] as? Date
    }

    static func uptime() -> TimeInterval {
        ProcessInfo.processInfo.systemUptime
    }

    static func freeSpace(at url: URL) throws -> Int? {
        let values = try url.resourceValues(forKeys: [.volumeAvailableCapacityKey])
        return values.volumeAvailableCapacity
    }
}
