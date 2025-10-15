import Testing
@testable import swift_draw_probability

// MARK: - CardRequirement Tests

@Test func cardRequirementInitialization() {
    let requirement = CardRequirement(
        cardName: "ブラック・マジシャン",
        availableCount: 3,
        requiredCount: 1
    )
    
    #expect(requirement.cardName == "ブラック・マジシャン")
    #expect(requirement.availableCount == 3)
    #expect(requirement.requiredCount == 1)
}

@Test func cardRequirementEquality() {
    let req1 = CardRequirement(cardName: "キングス・ナイト", availableCount: 3, requiredCount: 1)
    let req2 = CardRequirement(cardName: "キングス・ナイト", availableCount: 3, requiredCount: 1)
    let req3 = CardRequirement(cardName: "クイーンズ・ナイト", availableCount: 3, requiredCount: 1)
    
    #expect(req1 == req2)
    #expect(req1 != req3)
}
