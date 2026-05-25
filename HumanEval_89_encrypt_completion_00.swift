
/// Create a function encrypt that takes a string as an argument and
/// returns a string encrypted with the alphabet being rotated. 
/// The alphabet should be rotated in a manner such that the letters 
/// shift down by two multiplied to two places.
/// For example:
/// >>> encrypt(s: "hi")
/// "lm"
/// >>> encrypt(s: "asdfghjkl")
/// "ewhjklnop"
/// >>> encrypt(s: "gf")
/// "kj"
/// >>> encrypt(s: "et")
/// "ix"
func encrypt(s: String) -> String {
 
    var result = ""
    for i in 0..<s.length {
        let charCode = s[i].code
        let shift = 2 * (i + 1)
        let newCharCode = (charCode + shift) % 26
        result += String(Character.getNumericValue(newCharCode))
    }
    return result
}