
/// Write a function count_nums which takes an array of integers and returns
/// the number of elements which has a sum of digits > 0.
/// If a number is negative, then its first signed digit will be negative:
/// e.g. -123 has signed digits -1, 2, and 3.
/// >>> count_nums(arr: [] as [Int])
/// 0
/// >>> count_nums(arr: [-1, 11, -11])
/// 1
/// >>> count_nums(arr: [1, 1, 2])
/// 3
func count_nums(arr: [Int]) -> Int {
 // <--- modified to use a more descriptive name
    var count = 0
    for num in arr {
        var sum = 0
        for digit in num {
            sum += digit
            if sum > 0 {
                count += 1
            }
        }
    }
    return count
}