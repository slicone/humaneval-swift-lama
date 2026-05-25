
/// pairs_sum_to_zero takes an array of integers as an input.
/// it returns true if there are two distinct elements in the array that
/// sum to zero, and false otherwise.
/// >>> pairs_sum_to_zero(l: [1, 3, 5, 0])
/// false
/// >>> pairs_sum_to_zero(l: [1, 3, -2, 1])
/// false
/// >>> pairs_sum_to_zero(l: [1, 2, 3, 7])
/// false
/// >>> pairs_sum_to_zero(l: [2, 4, -5, 3, 5, 7])
/// true
/// >>> pairs_sum_to_zero(l: [1])
/// false
func pairs_sum_to_zero(l: [Int]) -> Bool {
 // type: [Int]
    var seen: Set<Int> = Set<Int>()
    for num in l {
        if seen.contains(-num) {
            return true
        }
        seen.add(num)
    }
    return false
}