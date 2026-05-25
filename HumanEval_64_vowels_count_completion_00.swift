
/// Write a function vowels_count which takes a string representing
/// a word as input and returns the number of vowels in the string.
/// Vowels in this case are 'a', 'e', 'i', 'o', 'u'. Here, 'y' is also a
/// vowel, but only when it is at the end of the given word.
/// Example:
/// >>> vowels_count(s: "abcde")
/// 2
/// >>> vowels_count(s: "ACEDY")
/// 3
func vowels_count(s: String) -> Int {
 // <--- Define the function
    var count = 0
    for c in s {
        if (c == 'a' || c == 'e' || c == 'i' || c == 'o' || c == 'u') {
            count += 1
        } else if (c == 'y' && s[s.length - 1] == 'e') {
            count += 1
        }
    }
    return count
}