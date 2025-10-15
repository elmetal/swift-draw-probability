import Foundation

/// The main struct for probability calculations.
public struct DrawProbabilityCalculator {
    /// The total number of cards in the deck.
    public let deckSize: Int
    /// The number of cards to draw.
    public let drawCount: Int
    
    /// Creates a new probability calculator.
    /// - Parameters:
    ///   - deckSize: The total number of cards in the deck.
    ///   - drawCount: The number of cards to draw.
    public init(deckSize: Int, drawCount: Int) {
        self.deckSize = deckSize
        self.drawCount = drawCount
    }
    
    /// Calculates the probability of satisfying multiple requirements.
    /// - Parameter requirements: An array of card requirements.
    /// - Returns: The probability of satisfying all requirements simultaneously.
    public func calculateProbability(requirements: [CardRequirement]) -> Double {
        // Basic validation
        guard !requirements.isEmpty else {
            return 1.0 // No requirements means probability 1.0
        }
        
        // Input validation
        guard validateRequirements(requirements) else {
            return 0.0
        }
        
        // Direct calculation for single requirement
        if requirements.count == 1 {
            return calculateSingleRequirement(requirements[0])
        }
        
        // Use inclusion-exclusion principle for multiple requirements (simplified version)
        return calculateMultipleRequirements(requirements)
    }
    
    /// Calculates the probability of satisfying a single requirement.
    /// - Parameter requirement: The card requirement.
    /// - Returns: The probability of satisfying the requirement.
    public func calculateSingleRequirement(_ requirement: CardRequirement) -> Double {
        // Basic validation
        guard requirement.availableCount > 0,
              requirement.requiredCount > 0,
              requirement.requiredCount <= requirement.availableCount,
              requirement.availableCount <= deckSize,
              requirement.requiredCount <= drawCount else {
            return 0.0
        }
        
        // Use hypergeometric distribution
        var probability = 0.0
        
        // Calculate probability of drawing required count or more
        for k in requirement.requiredCount...min(requirement.availableCount, drawCount) {
            probability += CombinatoricsHelper.hypergeometric(
                population: deckSize,
                success: requirement.availableCount,
                sample: drawCount,
                draws: k
            )
        }
        
        return probability
    }
    
    // MARK: - Private Methods
    
    /// Validates the requirements for correctness.
    private func validateRequirements(_ requirements: [CardRequirement]) -> Bool {
        // Basic validation for deck size and draw count
        guard deckSize > 0, drawCount > 0, drawCount <= deckSize else {
            return false
        }
        
        // Validate each requirement
        for requirement in requirements {
            guard requirement.availableCount > 0,
                  requirement.requiredCount > 0,
                  requirement.requiredCount <= requirement.availableCount,
                  requirement.availableCount <= deckSize,
                  requirement.requiredCount <= drawCount else {
                return false
            }
        }
        
        // Check that total available cards don't exceed deck size
        let totalAvailableCards = requirements.reduce(0) { $0 + $1.availableCount }
        guard totalAvailableCards <= deckSize else {
            return false
        }
        
        return true
    }
    
    /// Calculates probability for multiple requirements (simplified version).
    private func calculateMultipleRequirements(_ requirements: [CardRequirement]) -> Double {
        // Simplified version: multiply individual probabilities (assumes independence)
        // Note: This is an approximation and not the exact value
        var probability = 1.0
        
        for requirement in requirements {
            let singleProbability = calculateSingleRequirement(requirement)
            probability *= singleProbability
        }
        
        return probability
    }
}
