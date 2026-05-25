
/// Return array of all prefixes from shortest to longest of the input string
/// >>> all_prefixes(string: "abc")
/// ["a", "ab", "abc"]
func all_prefixes(string: String) -> [String] {
 // <--- changed to String
    var result = [String]()
    var current = ""
    for (index, char) in string.enumerated() {
        current += char
        if index == string.length - 1 {
            result.append(current)
        } else {
            if current != "" {
                result.append(current)
            }
            current = ""
        }
    }
    return result
}