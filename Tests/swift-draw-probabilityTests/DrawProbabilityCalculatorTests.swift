import Testing
@testable import swift_draw_probability

// MARK: - DrawProbabilityCalculator Tests

@Test func calculatorInitialization() {
    let calculator = DrawProbabilityCalculator(deckSize: 40, drawCount: 7)
    
    #expect(calculator.deckSize == 40)
    #expect(calculator.drawCount == 7)
}

@Test func singleRequirementProbability() {
    let calculator = DrawProbabilityCalculator(deckSize: 40, drawCount: 7)
    
    // Deck 40 cards, 3 target cards, draw 7 cards, need at least 1
    let requirement = CardRequirement(
        cardName: "ブラック・マジシャン",
        availableCount: 3,
        requiredCount: 1
    )
    
    let probability = calculator.calculateSingleRequirement(requirement)
    
    // Probability should be between 0 and 1
    #expect(probability > 0.0)
    #expect(probability <= 1.0)
    
    // Expected value is around 0.4
    #expect(probability > 0.3)
    #expect(probability < 0.5)
}

@Test func invalidRequirement() {
    let calculator = DrawProbabilityCalculator(deckSize: 40, drawCount: 7)
    
    // Invalid requirement (required count exceeds available count)
    let invalidRequirement = CardRequirement(
        cardName: "ジャックス・ナイト",
        availableCount: 2,
        requiredCount: 5
    )
    
    let probability = calculator.calculateSingleRequirement(invalidRequirement)
    #expect(probability == 0.0)
}

@Test func emptyRequirements() {
    let calculator = DrawProbabilityCalculator(deckSize: 40, drawCount: 7)
    let probability = calculator.calculateProbability(requirements: [])
    
    #expect(probability == 1.0)
}

@Test func multipleRequirements() {
    let calculator = DrawProbabilityCalculator(deckSize: 40, drawCount: 7)
    
    let requirements = [
        CardRequirement(cardName: "キングス・ナイト", availableCount: 3, requiredCount: 1),
        CardRequirement(cardName: "クィーンズ・ナイト", availableCount: 3, requiredCount: 1)
    ]
    
    let probability = calculator.calculateProbability(requirements: requirements)
    
    // Probability should be between 0 and 1
    #expect(probability > 0.0)
    #expect(probability <= 1.0)
}

@Test func boundaryValues() {
    // Deck size is 0
    let calculator1 = DrawProbabilityCalculator(deckSize: 0, drawCount: 7)
    let requirement = CardRequirement(cardName: "キングス・ナイト", availableCount: 3, requiredCount: 1)
    #expect(calculator1.calculateSingleRequirement(requirement) == 0.0)
    
    // Draw count is 0
    let calculator2 = DrawProbabilityCalculator(deckSize: 40, drawCount: 0)
    #expect(calculator2.calculateSingleRequirement(requirement) == 0.0)
    
    // Required count is 0
    let zeroRequirement = CardRequirement(cardName: "クィーンズ・ナイト", availableCount: 3, requiredCount: 0)
    let calculator3 = DrawProbabilityCalculator(deckSize: 40, drawCount: 7)
    #expect(calculator3.calculateSingleRequirement(zeroRequirement) == 0.0)
}
