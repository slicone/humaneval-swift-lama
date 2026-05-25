
/// Return true is array elements are monotonically increasing or decreasing.
/// >>> monotonic(l: [1, 2, 4, 20])
/// true
/// >>> monotonic(l: [1, 20, 4, 10])
/// false
/// >>> monotonic(l: [4, 1, 0, -10])
/// true
func monotonic(l: [Int]) -> Bool {
 // Monotonicity check
    var increasing = true
    var decreasing = true
    for i in 1..<l.count {
        if l[i-1] > l[i] {
            increasing = false
        } else if l[i-1] < l[i] {
            decreasing = false
        }
    }
    return increasing || decreasing
}