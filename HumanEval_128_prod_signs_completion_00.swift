
/// You are given an array arr of integers and you need to return
/// sum of magnitudes of integers multiplied by product of all signs
/// of each number in the array, represented by 1, -1 or 0.
/// Note: return nil for empty arr.
/// Example:
/// >>> prod_signs(arr: [1, 2, 2, -4])
/// 9
/// >>> prod_signs(arr: [0, 1])
/// 0
/// >>> prod_signs(arr: [] as [Int])
/// nil
func prod_signs(arr: [Int]) -> Int? {
 // Int? means Int can be nil
    if arr.isEmpty { return nil }
    var sum = 0
    var count = 0
    for num in arr {
        if num > 0 { sum += num * Int(count) }
        else if num < 0 { sum += num * Int(count) }
        count += 1
    }
    return sum
}