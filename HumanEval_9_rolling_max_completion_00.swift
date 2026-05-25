
/// From a given array of integers, generate an array of rolling maximum element found until given moment
/// in the sequence.
/// >>> rolling_max(numbers: [1, 2, 3, 2, 3, 4, 2])
/// [1, 2, 3, 3, 3, 4, 4]
func rolling_max(numbers: [Int]) -> [Int] {
 // returns an array of maximum elements found in the given sequence
    var max = numbers[0]
    var result = [Int]()
    var windowStart = 0
    var windowEnd = 0
    while windowEnd < numbers.count {
        if numbers[windowEnd] > max {
            max = numbers[windowEnd]
        }
        if windowEnd == numbers.count - 1 {
            result.append(max)
        }
        windowEnd += 1
    }
    return result
}