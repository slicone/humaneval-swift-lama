
/// Input are two strings a and b consisting only of 1s and 0s.
/// Perform binary XOR on these inputs and return result also as a string.
/// >>> string_xor(a: "010", b: "110")
/// "100"
func string_xor(a: String, b: String) -> String {
 // Changed to String
    var result = ""
    for (aIndex, aBit) in a.enumerated() {
        for (bIndex, bBit) in b.enumerated() {
            if aBit == bBit {
                result += "1"
            } else {
                result += "0"
            }
        }
    }
    return result
}