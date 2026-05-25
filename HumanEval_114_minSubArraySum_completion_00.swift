
/// Given an array of integers nums, find the minimum sum of any non-empty sub-array
/// of nums.
/// Example
/// >>> minSubArraySum(nums: [2, 3, 4, 1, 2, 4])
/// 1
/// >>> minSubArraySum(nums: [-1, -2, -3])
/// -6
func minSubArraySum(nums: [Int]) -> Int {
 // O(n) time complexity
    var sum = 0
    var min = Int.max
    var start = 0
    for (i, num) in nums.enumerated() {
        sum += num
        if sum < min {
            min = sum
            start = i
        }
    }
    return min
}