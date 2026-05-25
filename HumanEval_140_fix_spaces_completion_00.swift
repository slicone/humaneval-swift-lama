
/// Given a string text, replace all spaces in it with underscores, 
/// and if a string has more than 2 consecutive spaces, 
/// then replace all consecutive spaces with - 
/// >>> fix_spaces(text: " Example")
/// "Example"
/// >>> fix_spaces(text: " Example 1")
/// "Example_1"
/// >>> fix_spaces(text: " Example 2")
/// "_Example_2"
/// >>> fix_spaces(text: " Example 3")
/// "_Example-3"
func fix_spaces(text: String) -> String {
 
    var result = ""
    var spaceCount = 0
    for c in text {
        if c == ' ' {
            spaceCount += 1
        } else {
            result += c
            spaceCount = 0
        }
        if spaceCount > 2 {
            result += "-"
            spaceCount = 0
        }
    }
    return result
}