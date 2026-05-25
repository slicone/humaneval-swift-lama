
/// You are given an array of integers.
/// Write a function next_smallest() that returns the 2nd smallest element of the array.
/// Return nil if there is no such element.
/// >>> next_smallest(lst: [1, 2, 3, 4, 5])
/// 2
/// >>> next_smallest(lst: [5, 1, 4, 3, 2])
/// 2
/// >>> next_smallest(lst: [] as [Int])
/// nil
/// >>> next_smallest(lst: [1, 1])
/// nil
func next_smallest(lst: [Int]) -> Int? {
 // <--- changed to Int
    if lst.isEmpty { return nil }
    if lst.count == 1 { return nil }
    let sorted = lst.sorted()
    return sorted[1]
}