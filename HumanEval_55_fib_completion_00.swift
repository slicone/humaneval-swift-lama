
/// Return n-th Fibonacci number.
/// >>> fib(n: 10)
/// 55
/// >>> fib(n: 1)
/// 1
/// >>> fib(n: 8)
/// 21
func fib(n: Int) -> Int {
 // Int is a type in Swift
    if n <= 1 {
        return n
    }
    return fib(n: n - 1) + fib(n: n - 2)
}