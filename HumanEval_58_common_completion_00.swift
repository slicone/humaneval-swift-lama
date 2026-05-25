
/// Return sorted unique common elements for two arrays.
/// >>> common(l1: [1, 4, 3, 34, 653, 2, 5], l2: [5, 7, 1, 5, 9, 653, 121])
/// [1, 5, 653]
/// >>> common(l1: [5, 3, 2, 8], l2: [3, 2])
/// [2, 3]
func common(l1: [Int], l2: [Int]) -> [Int] {
 // type: [Int]
    var set1 = Set<Int>()
    var set2 = Set<Int>()
    for i in l1 {
        set1.insert(i)
    }
    for i in l2 {
        set2.insert(i)
    }
    var result = []
    for i in set1 {
        if set2.contains(i) {
            result.append(i)
        }
    }
    return result
}