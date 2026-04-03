// SharedDreamKit - 两个 App 都能 import 的公共模型
import Foundation

public struct DreamLink: Codable, Equatable {
    public let musicIntensity: Double     // 0~1
    public let spiritMood: String         // "happy", "excited", "chill"
    public let timestamp: Date
    
    public init(musicIntensity: Double, spiritMood: String) {
        self.musicIntensity = musicIntensity
        self.spiritMood = spiritMood
        self.timestamp = Date()
    }
}

// App Groups 共享容器
public extension UserDefaults {
    static let dreamGroup = UserDefaults(suiteName: "group.com.dreamworld.shared")!
    
    static func saveLink(_ link: DreamLink) {
        if let data = try? JSONEncoder().encode(link) {
            dreamGroup.set(data, forKey: "currentDreamLink")
        }
    }
    
    static func loadLink() -> DreamLink? {
        guard let data = dreamGroup.data(forKey: "currentDreamLink") else { return nil }
        return try? JSONDecoder().decode(DreamLink.self, from: data)
    }
}

// 联动模型
public struct RealmMonoBridge: Codable {
    public let soundscapeName: String
    public let spiritName: String
    public let combinedMood: String
    public let timestamp: Date
    
    public init(soundscapeName: String, spiritName: String, combinedMood: String) {
        self.soundscapeName = soundscapeName
        self.spiritName = spiritName
        self.combinedMood = combinedMood
        self.timestamp = Date()
    }
}
