
/// Given a positive integer N, return the total sum of its digits in binary.
/// Example
/// >>> solve(N: 1000)
/// "1"
/// >>> solve(N: 150)
/// "110"
/// >>> solve(N: 147)
/// "1100"
/// Variables:
/// @N integer
/// Constraints: 0 ≤ N ≤ 10000.
/// Output:
/// a string of binary number
func solve(N: Int) -> String {
 // Int is a type that can be used to represent integers
    var sum = 0
    var binary = ""
    while N > 0 {
        sum += N % 10
        binary = String(format: "%02d", N % 2) + binary
        N = N / 10
    }
    return binary
}