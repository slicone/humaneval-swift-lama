
/// Given a string representing a space separated lowercase letters, return a dictionary
/// of the letter with the most repetition and containing the corresponding count.
/// If several letters have the same occurrence, return all of them.
/// Example:
/// >>> histogram(test: "a b c")
/// ["a" : 1, "b" : 1, "c" : 1]
/// >>> histogram(test: "a b b a")
/// ["a" : 2, "b" : 2]
/// >>> histogram(test: "a b c a b")
/// ["a" : 2, "b" : 2]
/// >>> histogram(test: "b b b b a")
/// ["b" : 4]
/// >>> histogram(test: "")
/// [:] as [String : Int]
func histogram(test: String) -> [String : Int] {
 // type: String -> [String : Int]
    var result: [String : Int] = [:]
    for c in test {
        if let count = result[c] {
            result[c] = count + 1
        } else {
            result[c] = 1
        }
    }
    return result
}