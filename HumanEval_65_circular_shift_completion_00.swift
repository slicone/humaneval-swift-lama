
/// Circular shift the digits of the integer x, shift the digits right by shift
/// and return the result as a string.
/// If shift > number of digits, return digits reversed.
/// >>> circular_shift(x: 12, shift: 1)
/// "21"
/// >>> circular_shift(x: 12, shift: 2)
/// "12"
func circular_shift(x: Int, shift: Int) -> String {
 // Int -> Int because Int is a numeric type
    var str = String(x)
    var result = ""
    var count = 0
    for c in str {
        result += c
        count += 1
        if count == shift {
            count = 0
            if shift > str.count {
                shift = str.count - 1
            }
        }
    }
    return result
}