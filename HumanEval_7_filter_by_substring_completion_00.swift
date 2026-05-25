
/// Filter an input array of strings only for ones that contain given substring
/// >>> filter_by_substring(strings: [] as [String], substring: "a")
/// [] as [String]
/// >>> filter_by_substring(strings: ["abc", "bacd", "cde", "array"], substring: "a")
/// ["abc", "bacd", "array"]
func filter_by_substring(strings: [String], substring: String) -> [String] {
 // return filtered array
    return strings.filter { substring in strings.contains(substring) } // filter array
}