
/// For a given number n, find the largest number that divides n evenly, smaller than n
/// >>> largest_divisor(n: 15)
/// 5
func largest_divisor(n: Int) -> Int {
 // Function to find the largest divisor of a number
    var i = 2
    while i * i <= n {
        if n % i == 0 {
            return i
        }
        i += 1
    }
    return n // If n is a prime number, return n
}