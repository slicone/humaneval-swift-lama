
/// remove_vowels is a function that takes string and returns string without vowels.
/// >>> remove_vowels(text: "")
/// ""
/// >>> remove_vowels(text: "abcdef")
/// "bcdf"
/// >>> remove_vowels(text: "aaaaa")
/// ""
/// >>> remove_vowels(text: "aaBAA")
/// "B"
/// >>> remove_vowels(text: "zbcd")
/// "zbcd"
func remove_vowels(text: String) -> String {
 // <--- Modified function signature
    var vowels = "aeiouAEIOU" // Define vowels
    var result = ""
    for char in text {
        if !vowels.contains(String(char)) { // Check if char is not a vowel
            result += String(char) // Append char to result
        }
    }
    return result
}