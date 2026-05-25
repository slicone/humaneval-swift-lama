
/// Write a function that takes an array of numbers as input and returns 
/// the number of elements in the array that are greater than 10 and both 
/// first and last digits of a number are odd (1, 3, 5, 7, 9).
/// For example:
/// >>> specialFilter(nums: [15, -73, 14, -15])
/// 1
/// >>> specialFilter(nums: [33, -2, -3, 45, 21, 109])
/// 2
func specialFilter(nums: [Int]) -> Int {
 // type assert
    return nums.filter { num in
        let firstDigit = String(num).firstDigit()
        let lastDigit = String(num).lastDigit()
        return firstDigit == "1" && lastDigit == "1" && num > 10
    }.count
}