import Foundation

/// A structure that represents a single card requirement condition.
public struct CardRequirement: Equatable, Hashable {
    /// The name of the specific card.
    public let cardName: String
    /// The number of available cards in the deck.
    public let availableCount: Int
    /// The minimum number of cards required.
    public let requiredCount: Int
    
    /// Creates a new card requirement.
    /// - Parameters:
    ///   - cardName: The name of the card.
    ///   - availableCount: The number of available cards in the deck.
    ///   - requiredCount: The minimum number of cards required.
    public init(cardName: String, availableCount: Int, requiredCount: Int) {
        self.cardName = cardName
        self.availableCount = availableCount
        self.requiredCount = requiredCount
    }
}

// MARK: - CustomStringConvertible
extension CardRequirement: CustomStringConvertible {
    public var description: String {
        return "\(cardName): \(requiredCount)/\(availableCount)"
    }
}
