
/// You are given an array of numbers.
/// You need to return the sum of squared numbers in the given array,
/// round each element in the array to the upper int(Ceiling) first.
/// Examples:
/// >>> sum_squares(lst: [1.0, 2.0, 3.0])
/// 14
/// >>> sum_squares(lst: [1.0, 4.0, 9.0])
/// 98
/// >>> sum_squares(lst: [1.0, 3.0, 5.0, 7.0])
/// 84
/// >>> sum_squares(lst: [1.4, 4.2, 0.0])
/// 29
/// >>> sum_squares(lst: [-2.4, 1.0, 1.0])
/// 6
func sum_squares(lst: [Double]) -> Int {
 // type: [Double]
    var sum = 0
    for num in lst {
        sum += (num as Double).pow(2)
    }
    return Int(round(sum))
}