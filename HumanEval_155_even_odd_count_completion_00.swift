
/// Given an integer. return a tuple that has the number of even and odd digits respectively.
/// Example:
/// >>> even_odd_count(num: -12)
/// (1, 1)
/// >>> even_odd_count(num: 123)
/// (1, 2)
func even_odd_count(num: Int) -> (Int, Int) {
 // type annotation
    var count = 0
    var odd = 0
    var even = 0
    for digit in String(num).reversed() {
        if digit.isdigit() {
            if digit.count("0") == 1 {
                odd += 1
            } else {
                even += 1
            }
            count += 1
        }
    }
    return (count, odd, even)
}