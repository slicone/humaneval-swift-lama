
/// Filter an input array of strings only for ones that start with a given prefix.
/// >>> filter_by_prefix(strings: [] as [String], prefix: "a")
/// [] as [String]
/// >>> filter_by_prefix(strings: ["abc", "bcd", "cde", "array"], prefix: "a")
/// ["abc", "array"]
func filter_by_prefix(strings: [String], prefix: String) -> [String] {
 // <--- Modified function signature
    return strings.filter { $0.startsWith(prefix) } // <--- Modified filter expression
}