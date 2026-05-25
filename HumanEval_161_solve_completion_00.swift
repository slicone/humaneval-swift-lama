
/// You are given a string s.
/// if s[i] is a letter, reverse its case from lower to upper or vise versa, 
/// otherwise keep it as it is.
/// If the string contains no letters, reverse the string.
/// The function should return the resulted string.
/// Examples
/// >>> solve(s: "1234")
/// "4321"
/// >>> solve(s: "ab")
/// "AB"
/// >>> solve(s: "#a@C")
/// "#A@c"
func solve(s: String) -> String {
 // changed to lowercase
    var result = ""
    for (index, char) in s.enumerated() {
        if !isLetter(char) {
            result.append(char)
        } else {
            if index % 2 == 0 {
                result.append(char.lowercase())
            } else {
                result.append(char.uppercase())
            }
        }
    }
    return result
}