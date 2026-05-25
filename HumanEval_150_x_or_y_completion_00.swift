
/// A simple program which should return the value of x if n is 
/// a prime number and should return the value of y otherwise.
/// Examples:
/// >>> x_or_y(n: 7, x: 34, y: 12)
/// 34
/// >>> x_or_y(n: 15, x: 8, y: 5)
/// 5
func x_or_y(n: Int, x: Int, y: Int) -> Int {
 // function signature
    if n == 2 { // 2 is the only even prime number
        return x
    } else if n > 2 && isPrime(n) { // check if n is prime
        return y
    } else { // n is not prime
        return x
    }
}