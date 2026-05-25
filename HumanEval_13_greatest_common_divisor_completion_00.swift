
/// Return a greatest common divisor of two integers a and b
/// >>> greatest_common_divisor(a: 3, b: 5)
/// 1
/// >>> greatest_common_divisor(a: 25, b: 15)
/// 5
func greatest_common_divisor(a: Int, b: Int) -> Int {
 // Int is a type that can hold any integer
    var gcd = a
    while b > 0 {
        // Swap a and b
        var temp = a
        a = b
        b = temp
        // Divide a by b
        a = a / b
    }
    return gcd
}