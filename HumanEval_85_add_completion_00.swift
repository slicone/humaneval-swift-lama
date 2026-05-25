
/// Given a non-empty array of integers lst. add the even elements that are at odd indices..
/// Examples:
/// >>> add(lst: [4, 2, 6, 7])
/// 2
func add(lst: [Int]) -> Int {
 // return the sum of even elements at odd indices
    var result = 0
    for (i, num) in lst.enumerate() {
        if (i % 2 == 0 && num % 2 == 0) {
            result += num
        }
    }
    return result
}