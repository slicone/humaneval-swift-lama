
/// Return median of elements in the array l.
/// >>> median(l: [3, 1, 2, 4, 5])
/// 3
/// >>> median(l: [-10, 4, 6, 1000, 10, 20])
/// 15.0
func median(l: [Int]) -> Double {
 // type assertion
    if l.isEmpty { return 0.0 }
    let sortedL = l.sorted()
    let mid = sortedL.count / 2
    if sortedL.count % 2 == 0 {
        return (sortedL[mid - 1] + sortedL[mid]) / 2.0
    } else {
        return sortedL[mid]
    }
}