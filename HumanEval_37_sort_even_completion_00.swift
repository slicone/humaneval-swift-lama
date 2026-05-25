
/// This function takes an array l and returns an array l' such that
/// l' is identical to l in the odd indicies, while its values at the even indicies are equal
/// to the values of the even indicies of l, but sorted.
/// >>> sort_even(l: [1, 2, 3])
/// [1, 2, 3]
/// >>> sort_even(l: [5, 6, 3, 4])
/// [3, 6, 5, 4]
func sort_even(l: [Int]) -> [Int] {
 // type: [Int]
    var result = [Int]()
    var even = [Int]()
    var odd = [Int]()
    for i in l {
        if i % 2 == 0 {
            even.append(i)
        } else {
            odd.append(i)
        }
    }
    for i in 0..<even.count {
        result.append(even[i])
    }
    for i in 0..<odd.count {
        result.append(odd[i])
    }
    return result
}