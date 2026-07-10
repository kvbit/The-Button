import Foundation

/// Protocol for any playable button event.
protocol ButtonEventProtocol: Identifiable, Hashable {
    var id: String { get }
    var title: String { get }
    var description: String { get }
    var rarity: EventRarity { get }
    var category: EventCategory { get }
    var animation: EventAnimationType { get }
    var sound: SoundType { get }
    var unlockRequirements: EventUnlockRequirements { get }
    var shareMessage: String { get }
    var followUpEventID: String? { get }
    var collectibleReward: CollectibleType? { get }
    var miniGameType: MiniGameType? { get }
    var duration: TimeInterval { get }
}

/// Concrete event model — the core unit of surprise.
struct ButtonEvent: ButtonEventProtocol, Codable, Equatable, Hashable {
    let id: String
    let title: String
    let description: String
    let rarity: EventRarity
    let category: EventCategory
    let animation: EventAnimationType
    let sound: SoundType
    let unlockRequirements: EventUnlockRequirements
    let shareMessage: String
    let followUpEventID: String?
    let collectibleReward: CollectibleType?
    let miniGameType: MiniGameType?
    let duration: TimeInterval

    init(
        id: String,
        title: String,
        description: String,
        rarity: EventRarity,
        category: EventCategory,
        animation: EventAnimationType,
        sound: SoundType,
        unlockRequirements: EventUnlockRequirements = .none,
        shareMessage: String? = nil,
        followUpEventID: String? = nil,
        collectibleReward: CollectibleType? = nil,
        miniGameType: MiniGameType? = nil,
        duration: TimeInterval = 3.0
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.rarity = rarity
        self.category = category
        self.animation = animation
        self.sound = sound
        self.unlockRequirements = unlockRequirements
        self.shareMessage = shareMessage ?? "I just triggered \"\(title)\" on The Button! 🎲"
        self.followUpEventID = followUpEventID
        self.collectibleReward = collectibleReward
        self.miniGameType = miniGameType
        self.duration = duration
    }
}
