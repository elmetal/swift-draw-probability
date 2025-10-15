import Testing
@testable import swift_draw_probability

@Test func example() async throws {
    // 基本的な使用例テスト
    let calculator = DrawProbabilityCalculator(deckSize: 40, drawCount: 7)
    
    let requirements = [
        CardRequirement(cardName: "ブラック・マジシャン", availableCount: 3, requiredCount: 1),
        CardRequirement(cardName: "青眼の白龍", availableCount: 3, requiredCount: 1)
    ]
    
    let probability = calculator.calculateProbability(requirements: requirements)
    
    // 確率は0より大きく1より小さい
    #expect(probability > 0.0)
    #expect(probability <= 1.0)
}

@Test func singleRequirementTest() async throws {
    let calculator = DrawProbabilityCalculator(deckSize: 40, drawCount: 7)
    
    let requirement = CardRequirement(
        cardName: "死者蘇生",
        availableCount: 1,
        requiredCount: 1
    )
    
    let probability = calculator.calculateSingleRequirement(requirement)
    
    // 1枚しかないカードを引く確率は約17.5%
    #expect(probability > 0.15)
    #expect(probability < 0.20)
}
