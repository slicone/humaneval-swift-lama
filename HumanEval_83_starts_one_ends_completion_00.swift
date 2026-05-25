
/// Given a positive integer n, return the count of the numbers of n-digit
/// positive integers that start or end with 1.
func starts_one_ends(n: Int) -> Int {
 // 1-based indexing
    var count = 0
    for i in 1...10 {
        count += 9 * i
    }
    return count
}