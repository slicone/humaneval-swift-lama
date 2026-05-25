
/// You are given a word. Your task is to find the closest vowel that stands between 
/// two consonants from the right side of the word (case sensitive).
/// Vowels in the beginning and ending doesn't count. Return empty string if you didn't
/// find any vowel met the above condition. 
/// You may assume that the given string contains English letter only.
/// Example:
/// >>> get_closest_vowel(word: "yogurt")
/// "u"
/// >>> get_closest_vowel(word: "FULL")
/// "U"
/// >>> get_closest_vowel(word: "quick")
/// ""
/// >>> get_closest_vowel(word: "ab")
/// ""
func get_closest_vowel(word: String) -> String {
 // returns the closest vowel to the right of the first consonant
    var vowels = ["a", "e", "i", "o", "u"]
    var result = ""
    var index = 0
    for (index in word.reversed()) {
        if (index == 0) {
            if (vowels.contains(word[index])) {
                result = word[index]
                break
            }
        } else if (index == word.length - 1) {
            if (vowels.contains(word[index])) {
                result = word[index]
                break
            }
        } else {
            if (vowels.contains(word[index])) {
                result = word[index]
                break
            }
        }
    }
    return result
}