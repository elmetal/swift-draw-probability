import Testing
@testable import swift_draw_probability

// MARK: - CombinatoricsHelper Tests

@Test func factorial() {
    // Basic cases
    #expect(CombinatoricsHelper.factorial(0) == 1)
    #expect(CombinatoricsHelper.factorial(1) == 1)
    #expect(CombinatoricsHelper.factorial(2) == 2)
    #expect(CombinatoricsHelper.factorial(3) == 6)
    #expect(CombinatoricsHelper.factorial(4) == 24)
    #expect(CombinatoricsHelper.factorial(5) == 120)
    
    // Negative values
    #expect(CombinatoricsHelper.factorial(-1) == 0)
}

@Test func combination() {
    // Basic cases
    #expect(abs(CombinatoricsHelper.combination(5, 2) - 10.0) < 0.001)
    #expect(abs(CombinatoricsHelper.combination(10, 3) - 120.0) < 0.001)
    #expect(abs(CombinatoricsHelper.combination(6, 0) - 1.0) < 0.001)
    #expect(abs(CombinatoricsHelper.combination(6, 6) - 1.0) < 0.001)
    
    // Boundary values
    #expect(abs(CombinatoricsHelper.combination(5, 10) - 0.0) < 0.001)
    #expect(abs(CombinatoricsHelper.combination(5, -1) - 0.0) < 0.001)
}

@Test func hypergeometric() {
    // Basic hypergeometric distribution test
    // Deck 40 cards, 3 target cards, draw 7 cards, get 1 target card
    let probability = CombinatoricsHelper.hypergeometric(
        population: 40,
        success: 3,
        sample: 7,
        draws: 1
    )
    
    // Expected value is around 0.4
    #expect(probability > 0.3)
    #expect(probability < 0.5)
    
    // Boundary value test
    #expect(abs(CombinatoricsHelper.hypergeometric(
        population: 40,
        success: 3,
        sample: 7,
        draws: 10
    ) - 0.0) < 0.001)
}
