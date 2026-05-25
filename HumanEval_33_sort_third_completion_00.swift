
/// This function takes an array l and returns an array l' such that
/// l' is identical to l in the indicies that are not divisible by three, while its values at the indicies that are divisible by three are equal
/// to the values of the corresponding indicies of l, but sorted.
/// >>> sort_third(l: [1, 2, 3])
/// [1, 2, 3]
/// >>> sort_third(l: [5, 6, 3, 4, 8, 9, 2])
/// [2, 6, 3, 4, 8, 9, 5]
func sort_third(l: [Int]) -> [Int] {
 // type: [Int]
    var result = [Int]()
    var i = 0
    var j = 0
    while i < l.count {
        if i % 3 == 0 {
            result.append(l[i])
        } else {
            result.append(l[j])
            j += 1
        }
        i += 1
    }
    return result
}