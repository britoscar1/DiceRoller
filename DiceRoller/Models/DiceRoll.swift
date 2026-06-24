import Foundation

struct DiceRoll: Identifiable {
    let id: UUID
    let value: Int
    let createdAt: Date

    init(value: Int, createdAt: Date) {
        self.id = UUID()
        self.value = value
        self.createdAt = createdAt
    }
}
