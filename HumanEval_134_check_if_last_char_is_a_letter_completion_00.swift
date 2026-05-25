
/// Create a function that returns true if the last character
/// of a given string is an alphabetical character and is not
/// a part of a word, and false otherwise.
/// Note: "word" is a group of characters separated by space.
/// Examples:
/// >>> check_if_last_char_is_a_letter(txt: "apple pie")
/// false
/// >>> check_if_last_char_is_a_letter(txt: "apple pi e")
/// true
/// >>> check_if_last_char_is_a_letter(txt: "apple pi e ")
/// false
/// >>> check_if_last_char_is_a_letter(txt: "")
/// false
func check_if_last_char_is_a_letter(txt: String) -> Bool {
 // Return true if last character is a letter and not part of a word
    var lastChar = txt.last
    return lastChar.isLetter && !txt.contains(lastChar) // Check if last character is a letter and not part of a word
}