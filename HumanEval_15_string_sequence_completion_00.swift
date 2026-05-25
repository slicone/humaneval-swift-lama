
/// Return a string containing space-delimited numbers starting from 0 upto n inclusive.
/// >>> string_sequence(n: 0)
/// "0"
/// >>> string_sequence(n: 5)
/// "0 1 2 3 4 5"
func string_sequence(n: Int) -> String {
 // type: n -> Int
    var result = ""
    for i in 0..<n {
        result += String(i)
        if i < n - 1 {
            result += " "
        }
    }
    return result
}