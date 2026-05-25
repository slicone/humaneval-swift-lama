
/// Return true if a given number is prime, and false otherwise.
/// >>> is_prime(n: 6)
/// false
/// >>> is_prime(n: 101)
/// true
/// >>> is_prime(n: 11)
/// true
/// >>> is_prime(n: 13441)
/// true
/// >>> is_prime(n: 61)
/// true
/// >>> is_prime(n: 4)
/// false
/// >>> is_prime(n: 1)
/// false
func is_prime(n: Int) -> Bool {
 // <--- Define a function with a single parameter n
    if n <= 1 { // <--- Check if n is less than or equal to 1
        return false
    }
    for i in 2...n { // <--- Check if n is divisible by any number from 2 to n
        if n % i == 0 { // <--- If n is divisible by i, it's not prime
            return false
        }
    }
    return true // <--- If n is not divisible by any number, it's prime
}