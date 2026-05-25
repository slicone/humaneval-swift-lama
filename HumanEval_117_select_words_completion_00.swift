
/// Given a string s and a natural number n, you have been tasked to implement 
/// a function that returns an array of all words from string s that contain exactly 
/// n consonants, in order these words appear in the string s.
/// If the string s is empty then the function should return an empty array.
/// Note: you may assume the input string contains only letters and spaces.
/// Examples:
/// >>> select_words(s: "Mary had a little lamb", n: 4)
/// ["little"]
/// >>> select_words(s: "Mary had a little lamb", n: 3)
/// ["Mary", "lamb"]
/// >>> select_words(s: "simple white space", n: 2)
/// [] as [String]
/// >>> select_words(s: "Hello world", n: 4)
/// ["world"]
/// >>> select_words(s: "Uncle sam", n: 3)
/// ["Uncle"]
func select_words(s: String, n: Int) -> [String] {
 // Type annotations
    var words = [String]()
    var consonants = 0
    var vowels = 0
    var word = ""
    var wordArray = [String]()
    for c in s {
        if c == ' ' {
            if !word.isEmpty {
                if consonants == n {
                    wordArray.append(word)
                }
                consonants = 0
                vowels = 0
                word = ""
            }
        } else if c.isLetter() {
            if c.lowercased() == 'a' {
                vowels += 1
            } else {
                consonants += 1
            }
        } else {
            break
        }
    }
    if !word.isEmpty {
        if consonants == n {
            wordArray.append(word)
        }
        consonants = 0
        vowels = 0
        word = ""
    }
    return wordArray
}