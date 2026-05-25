
/// Everyone knows Fibonacci sequence, it was studied deeply by mathematicians in 
/// the last couple centuries. However, what people don't know is Tribonacci sequence.
/// Tribonacci sequence is defined by the recurrence:
/// tri(1) = 3
/// tri(n) = 1 + n / 2, if n is even.
/// tri(n) =  tri(n - 1) + tri(n - 2) + tri(n + 1), if n is odd.
/// For example:
/// tri(2) = 1 + (2 / 2) = 2
/// tri(4) = 3
/// tri(3) = tri(2) + tri(1) + tri(4)
/// = 2 + 3 + 3 = 8 
/// You are given a non-negative integer number n, you have to a return an array of the 
/// first n + 1 numbers of the Tribonacci sequence.
/// Examples:
/// >>> tri(n: 3)
/// [1, 3, 2, 8]
func tri(n: Int) -> [Int] {
 // n is a non-negative integer
    var result = [Int]()
    var a = 1
    var b = 1
    var c = 1
    for i in 1...n + 1 {
        if i == 1 {
            result.append(a)
        } else if i == 2 {
            result.append(b)
        } else if i == 3 {
            result.append(c)
        } else {
            if (i & 1) == 1 {
                result.append(a)
                a = b + a + c
            } else {
                result.append(b)
                b = a + b + c
                a = c + a + b
            }
        }
    }
    return result
}