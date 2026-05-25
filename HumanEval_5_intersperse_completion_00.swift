
/// Insert a number 'delimeter' between every two consecutive elements of input array `numbers'
/// >>> intersperse(numbers: [] as [Int], delimeter: 4)
/// [] as [Int]
/// >>> intersperse(numbers: [1, 2, 3], delimeter: 4)
/// [1, 4, 2, 4, 3]
func intersperse(numbers: [Int], delimeter: Int) -> [Int] {
 // Introducing a new function
    var result = [Int]()
    var index = 0
    while index < numbers.count {
        result.append(numbers[index])
        index += 1
        if index < numbers.count {
            result.append(delimeter)
        }
    }
    return result
}