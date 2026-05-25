
/// Given array of integers, return array in strange order.
/// Strange sorting, is when you start with the minimum value,
/// then maximum of the remaining integers, then minimum and so on.
/// Examples:
/// >>> strange_sort_list(lst: [1, 2, 3, 4])
/// [1, 4, 2, 3]
/// >>> strange_sort_list(lst: [5, 5, 5, 5])
/// [5, 5, 5, 5]
/// >>> strange_sort_list(lst: [] as [Int])
/// [] as [Int]
func strange_sort_list(lst: [Int]) -> [Int] {
 // Type annotation
    if lst.isEmpty {
        return []
    }
    let min = lst.min()
    let max = lst.max()
    let rest = lst.filter { $0 < min }
    let rest2 = lst.filter { $0 > max }
    return rest + rest2
}