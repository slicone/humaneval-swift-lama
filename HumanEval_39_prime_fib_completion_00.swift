
/// prime_fib returns n-th number that is a Fibonacci number and it's also prime.
/// >>> prime_fib(n: 1)
/// 2
/// >>> prime_fib(n: 2)
/// 3
/// >>> prime_fib(n: 3)
/// 5
/// >>> prime_fib(n: 4)
/// 13
/// >>> prime_fib(n: 5)
/// 89
func prime_fib(n: Int) -> Int {
 // n is the position of the number in the sequence
    var fib = [2, 3] // 0th and 1st Fibonacci numbers
    var i = 2
    while i < n {
        fib.append(fib[i-1] + fib[i-2]) // calculate the next Fibonacci number
        i += 1
    }
    return fib[n-1] // return the nth Fibonacci number
}