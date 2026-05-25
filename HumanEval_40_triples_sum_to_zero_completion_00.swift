
/// triples_sum_to_zero takes an array of integers as an input.
/// it returns true if there are three distinct elements in the array that
/// sum to zero, and false otherwise.
/// >>> triples_sum_to_zero(l: [1, 3, 5, 0])
/// false
/// >>> triples_sum_to_zero(l: [1, 3, -2, 1])
/// true
/// >>> triples_sum_to_zero(l: [1, 2, 3, 7])
/// false
/// >>> triples_sum_to_zero(l: [2, 4, -5, 3, 9, 7])
/// true
/// >>> triples_sum_to_zero(l: [1])
/// false
func triples_sum_to_zero(l: [Int]) -> Bool {
 // type: [Int]
    var seen = [false] * 1000000 // assuming 1000000 elements
    for num in l {
        if seen[num] {
            return true
        }
        seen[num] = true
    }
    return false
}