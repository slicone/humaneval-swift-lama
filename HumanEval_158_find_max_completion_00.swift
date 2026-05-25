
/// Write a function that accepts an array of strings.
/// The array contains different words. Return the word with maximum number
/// of unique characters. If multiple strings have maximum number of unique
/// characters, return the one which comes first in lexicographical order.
/// >>> find_max(words: ["name", "of", "string"])
/// "string"
/// >>> find_max(words: ["name", "enam", "game"])
/// "enam"
/// >>> find_max(words: ["aaaaaaa", "bb", "cc"])
/// "aaaaaaa"
func find_max(words: [String]) -> String {
 // changed to [String]
    var maxWord = words[0]
    var maxCount = 0
    var maxCharCount = 0
    for word in words {
        let wordChars = word.chars().map { $0.count { $0 == 'a' } }
        if wordChars.count > maxCount {
            maxWord = word
            maxCount = wordChars.count
            maxCharCount = 0
        } else if wordChars.count == maxCount {
            if word < maxWord {
                maxWord = word
            }
        }
    }
    return maxWord
}