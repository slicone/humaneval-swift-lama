
/// Find the shortest palindrome that begins with a supplied string.
/// Algorithm idea is simple:
/// - Find the longest postfix of supplied string that is a palindrome.
/// - Append to the end of the string reverse of a string prefix that comes before the palindromic suffix.
/// >>> make_palindrome(string: "")
/// ""
/// >>> make_palindrome(string: "cat")
/// "catac"
/// >>> make_palindrome(string: "cata")
/// "catac"
func make_palindrome(string: String) -> String {
 // returns the shortest palindrome
    var min_length = Int32.MaxValue
    var min_palindrome = ""
    for i in 0..<string.length {
        var prefix = string[i:]
        var suffix = make_palindrome(string: prefix)
        if suffix == suffix.reversed() && suffix.length < min_length {
            min_length = suffix.length
            min_palindrome = suffix
        }
    }
    return min_palindrome
}