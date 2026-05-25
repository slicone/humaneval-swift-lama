
/// Given a positive integer n, you have to make a pile of n levels of stones.
/// The first level has n stones.
/// The number of stones in the next level is:
/// - the next odd number if n is odd.
/// - the next even number if n is even.
/// Return the number of stones in each level in an array, where element at index
/// i represents the number of stones in the level (i+1).
/// Examples:
/// >>> make_a_pile(n: 3)
/// [3, 5, 7]
func make_a_pile(n: Int) -> [Int] {
 // Int is the type of the input parameter n
    var pile: [Int] = []
    var count: Int = 1
    var odd: Int = 0
    var even: Int = 0
    
    for i in 1...n {
        if i % 2 == 0 {
            pile.append(2 * count)
            count += 1
        } else {
            pile.append(2 * count + 1)
            count += 2
        }
        if i == n {
            odd = count
            even = count
        }
    }
    return pile
}