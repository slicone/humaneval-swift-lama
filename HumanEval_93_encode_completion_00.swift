
/// Write a function that takes a message, and encodes in such a 
/// way that it swaps case of all letters, replaces all vowels in 
/// the message with the letter that appears 2 places ahead of that 
/// vowel in the english alphabet. 
/// Assume only letters. 
/// Examples:
/// >>> encode(message: "test")
/// "TGST"
/// >>> encode(message: "This is a message")
/// "tHKS KS C MGSSCGG"
func encode(message: String) -> String {
 
    var result = ""
    for c in message {
        if c.isLetter() {
            var index = c.unicodeCodePoint - 96
            if index < 0 || index >= 26 {
                index = 0
            }
            var newChar = String(unicode64(index) + 64)
            result += newChar
        } else {
            result += c
        }
    }
    return result
}