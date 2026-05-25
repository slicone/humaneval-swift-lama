
/// Given a string, find out how many distinct characters (regardless of case) does it consist of
/// >>> count_distinct_characters(string: "xyzXYZ")
/// 3
/// >>> count_distinct_characters(string: "Jerry")
/// 4
func count_distinct_characters(string: String) -> Int {
 
    // Convert the string to lowercase
    let lowerCaseString = string.lowercased()
    // Create a set of unique characters
    let uniqueChars = Set(lowerCaseString)
    // Return the size of the set
    return uniqueChars.count
}