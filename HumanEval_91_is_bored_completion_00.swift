
/// You'll be given a string of words, and your task is to count the number
/// of boredoms. A boredom is a sentence that starts with the word "I".
/// Sentences are delimited by '.', '?' or '!'.
/// For example:
/// >>> is_bored(S: "Hello world")
/// 0
/// >>> is_bored(S: "The sky is blue. The sun is shining. I love this weather")
/// 1
func is_bored(S: String) -> Int {
 // type: String -> Int
    var count = 0
    var i = 0
    while i < S.count {
        if S[i] == '.' || S[i] == '?' || S[i] == '!' {
            count += 1
            i += 1
        } else if S[i] == ' ' {
            i += 1
        } else {
            break
        }
    }
    return count
}