
/// sum_to_n is a function that sums numbers from 1 to n.
/// >>> sum_to_n(n: 30)
/// 465
/// >>> sum_to_n(n: 100)
/// 5050
/// >>> sum_to_n(n: 5)
/// 15
/// >>> sum_to_n(n: 10)
/// 55
/// >>> sum_to_n(n: 1)
/// 1
func sum_to_n(n: Int) -> Int {
 // <--- This is the function definition
    var total: Int = 0
    for i in 1...n {
        total += i
    }
    return total
}