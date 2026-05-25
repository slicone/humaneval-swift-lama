
/// Create a function which returns the largest index of an element which
/// is not greater than or equal to the element immediately preceding it. If
/// no such element exists then return -1. The given array will not contain
/// duplicate values.
/// Examples:
/// >>> can_arrange(arr: [1, 2, 4, 3, 5])
/// 3
/// >>> can_arrange(arr: [1, 2, 3])
/// -1
func can_arrange(arr: [Int]) -> Int {
 // Return the largest index of an element which is not greater than or equal to the element immediately preceding it.
    var n = arr.count
    var max = 0
    var prev = -1
    for i in 1..<n {
        if arr[i] > prev {
            max = max.max(max)
        }
        prev = arr[i]
    }
    return max
}