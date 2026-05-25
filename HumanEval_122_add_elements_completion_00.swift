
/// Given a non-empty array of integers arr and an integer k, return
/// the sum of the elements with at most two digits from the first k elements of arr.
/// Example:
/// >>> add_elements(arr: [111, 21, 3, 4000, 5, 6, 7, 8, 9], k: 4)
/// 24
/// Constraints:
/// 1. 1 <= len(arr) <= 100
/// 2. 1 <= k <= len(arr)
func add_elements(arr: [Int], k: Int) -> Int {
 // Int
    var sum = 0
    var count = 0
    for i in 0..<arr.count {
        if arr[i] < 100 {
            sum += arr[i]
            count += 1
        }
        if count >= 2 {
            break
        }
    }
    return sum
}