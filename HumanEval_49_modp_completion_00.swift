
/// Return 2^n modulo p (be aware of numerics).
/// >>> modp(n: 3, p: 5)
/// 3
/// >>> modp(n: 1101, p: 101)
/// 2
/// >>> modp(n: 0, p: 101)
/// 1
/// >>> modp(n: 3, p: 11)
/// 8
/// >>> modp(n: 100, p: 101)
/// 1
func modp(n: Int, p: Int) -> Int {
 // 2^n modulo p
    var result = 1
    for i in 1...n {
        result = (result * 2) % p
    }
    return result
}