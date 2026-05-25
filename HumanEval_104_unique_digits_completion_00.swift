
/// Given an array of positive integers x. return a sorted array of all 
/// elements that hasn't any even digit.
/// Note: Returned array should be sorted in increasing order.
/// For example:
/// >>> unique_digits(x: [15, 33, 1422, 1])
/// [1, 15, 33]
/// >>> unique_digits(x: [152, 323, 1422, 10])
/// [] as [Int]
func unique_digits(x: [Int]) -> [Int] {
 // returns an array of unique digits
    var result = []
    var seen = Set<Int>()
    for num in x {
        if !seen.contains(num) {
            seen.add(num)
            result.append(num)
        }
    }
    return result
}