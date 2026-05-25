
/// Return only positive numbers in the array.
/// >>> get_positive(l: [-1, 2, -4, 5, 6])
/// [2, 5, 6]
/// >>> get_positive(l: [5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10])
/// [5, 3, 2, 3, 9, 123, 1]
func get_positive(l: [Int]) -> [Int] {
 // Return only positive numbers in the array.
    return l.filter { $0 > 0 } // Filter out non-positive numbers.
}