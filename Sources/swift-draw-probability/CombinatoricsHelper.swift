import Foundation

/// A helper struct for combinatorics calculations.
public struct CombinatoricsHelper {
    
    /// Calculates the number of combinations (nCr).
    /// - Parameters:
    ///   - n: The total number of items.
    ///   - r: The number of items to choose.
    /// - Returns: The number of combinations.
    public static func combination(_ n: Int, _ r: Int) -> Double {
        // Basic boundary value checks
        if r < 0 || r > n {
            return 0.0
        }
        if r == 0 || r == n {
            return 1.0
        }
        
        // Use n-r for efficiency when r > n/2
        let k = min(r, n - r)
        
        // Direct calculation for small values
        if n <= 20 {
            return Double(factorial(n)) / Double(factorial(k) * factorial(n - k))
        }
        
        // Use logarithms for large values to prevent overflow
        var result = 0.0
        for i in 0..<k {
            result += log(Double(n - i)) - log(Double(i + 1))
        }
        return exp(result)
    }
    
    /// Calculates the factorial of a number.
    /// - Parameter n: The number to calculate the factorial for.
    /// - Returns: The factorial value of n.
    public static func factorial(_ n: Int) -> Int {
        if n < 0 {
            return 0
        }
        if n == 0 || n == 1 {
            return 1
        }
        
        var result = 1
        for i in 2...n {
            result *= i
        }
        return result
    }
    
    /// Calculates the hypergeometric probability.
    /// - Parameters:
    ///   - population: The population size (total deck size).
    ///   - success: The number of success states (target card count).
    ///   - sample: The sample size (number of cards to draw).
    ///   - draws: The number of successes (number of target cards drawn).
    /// - Returns: The hypergeometric probability.
    public static func hypergeometric(
        population: Int,
        success: Int,
        sample: Int,
        draws: Int
    ) -> Double {
        // Basic boundary value checks
        if population < 0 || success < 0 || sample < 0 || draws < 0 {
            return 0.0
        }
        if success > population || draws > success || sample > population {
            return 0.0
        }
        if draws > sample {
            return 0.0
        }
        
        // Hypergeometric distribution formula:
        // P(X = k) = C(K,k) * C(N-K,n-k) / C(N,n)
        // Where:
        // N = population (population size)
        // K = success (number of success states)
        // n = sample (sample size)
        // k = draws (number of successes)
        
        let numerator = combination(success, draws) * combination(population - success, sample - draws)
        let denominator = combination(population, sample)
        
        if denominator == 0 {
            return 0.0
        }
        
        return numerator / denominator
    }
}
