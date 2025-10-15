// Swift Draw Probability Library
// A library for calculating probabilities when drawing cards from a deck

// Export the main API
public struct SwiftDrawProbability {
    /// The version of this library.
    public static let version = "1.0.0"
    
    /// A helper function for quick probability calculations.
    /// - Parameters:
    ///   - deckSize: The total number of cards in the deck.
    ///   - drawCount: The number of cards to draw.
    ///   - cardCount: The number of target cards.
    ///   - requiredCount: The minimum number of cards required.
    /// - Returns: The probability.
    public static func quickProbability(
        deckSize: Int,
        drawCount: Int,
        cardCount: Int,
        requiredCount: Int
    ) -> Double {
        let calculator = DrawProbabilityCalculator(deckSize: deckSize, drawCount: drawCount)
        let requirement = CardRequirement(
            cardName: "Target Card",
            availableCount: cardCount,
            requiredCount: requiredCount
        )
        return calculator.calculateSingleRequirement(requirement)
    }
}
