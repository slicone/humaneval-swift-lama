
/// Return the largest prime factor of n. Assume n > 1 and is not a prime.
/// >>> largest_prime_factor(n: 13195)
/// 29
/// >>> largest_prime_factor(n: 2048)
/// 2
func largest_prime_factor(n: Int) -> Int {
 // Int is the type of n
    var i = 2
    while i * i <= n {
        if n % i == 0 {
            return i
        }
        i += 1
    }
    return n
}