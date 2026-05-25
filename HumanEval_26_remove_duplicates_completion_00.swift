
/// From an array of integers, remove all elements that occur more than once.
/// Keep order of elements left the same as in the input.
/// >>> remove_duplicates(numbers: [1, 2, 3, 2, 4])
/// [1, 3, 4]
func remove_duplicates(numbers: [Int]) -> [Int] {
 // <--- Modified function signature
    var seen = [Int: Int]()
    var result = []
    for num in numbers {
        if seen[num] == 0 {
            seen[num] = 1
            result.append(num)
        }
    }
    return result
}