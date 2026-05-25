
/// Given a non-empty array of integers, return the sum of all of the odd elements that are in even positions.
/// Examples
/// >>> solution(lst: [5, 8, 7, 1])
/// 12
/// >>> solution(lst: [3, 3, 3, 3, 3])
/// 9
/// >>> solution(lst: [30, 13, 24, 321])
/// 0
func solution(lst: [Int]) -> Int {
 // modified to use a single loop
    var sum = 0
    for i in 0..<lst.count {
        if i % 2 == 0 { // even position
            if lst[i] % 2 == 1 { // odd element
                sum += lst[i]
            }
        }
    }
    return sum
}