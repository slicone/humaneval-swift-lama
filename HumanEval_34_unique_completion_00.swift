
/// Return sorted unique elements in an array
/// >>> unique(l: [5, 3, 5, 2, 3, 3, 9, 0, 123])
/// [0, 2, 3, 5, 9, 123]
func unique(l: [Int]) -> [Int] {
 // return a new array with unique elements
    var set = Set<Int>()
    var result = [Int]()
    for num in l {
        if !set.contains(num) {
            set.add(num)
            result.append(num)
        }
    }
    return result
}