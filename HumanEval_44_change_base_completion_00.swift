
/// Change numerical base of input number x to base.
/// return string representation after the conversion.
/// base numbers are less than 10.
/// >>> change_base(x: 8, base: 3)
/// "22"
/// >>> change_base(x: 8, base: 2)
/// "1000"
/// >>> change_base(x: 7, base: 2)
/// "111"
func change_base(x: Int, base: Int) -> String {
 // <--- modified function signature
    var result = ""
    var n = x
    var b = base
    while n > 0 {
        let r = n % b
        n = n / b
        result = String(r) + result
    }
    return result
}