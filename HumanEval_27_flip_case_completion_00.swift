
/// For a given string, flip lowercase characters to uppercase and uppercase to lowercase.
/// >>> flip_case(string: "Hello")
/// "hELLO"
func flip_case(string: String) -> String {
 // <--- Modified function signature
    var result = ""
    for c in string {
        if c.isLower() {
            result += "Uppercase"
        } else if c.isUpper() {
            result += "Lowercase"
        } else {
            result += c
        }
    }
    return result
}