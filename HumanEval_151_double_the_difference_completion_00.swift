
/// Given an array of numbers, return the sum of squares of the numbers
/// in the array that are odd. Ignore numbers that are negative or not integers.
/// >>> double_the_difference(lst: [1, 3, 2, 0])
/// 10
/// >>> double_the_difference(lst: [-1, -2, 0])
/// 0
/// >>> double_the_difference(lst: [9, -2])
/// 81
/// >>> double_the_difference(lst: [0])
/// 0
/// If the input array is empty, return 0.
func double_the_difference(lst: [Double]) -> Int {
 // type: [Double]
    var sum = 0
    for num in lst {
        if num > 0 && num % 2 == 1 {
            sum += num * num
        }
    }
    return sum
}