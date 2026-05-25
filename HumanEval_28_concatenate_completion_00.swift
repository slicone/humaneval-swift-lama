
/// Concatenate array of strings into a single string
/// >>> concatenate(strings: [] as [String])
/// ""
/// >>> concatenate(strings: ["a", "b", "c"])
/// "abc"
func concatenate(strings: [String]) -> String {
 // <--- Modified function signature
    var result = ""
    for string in strings {
        result += string
    }
    return result
}