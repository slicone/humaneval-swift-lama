
/// You are given an array of two strings, both strings consist of open
/// parentheses '(' or close parentheses ')' only.
/// Your job is to check if it is possible to concatenate the two strings in
/// some order, that the resulting string will be good.
/// A string S is considered to be good if and only if all parentheses in S
/// are balanced. For example: the string '(())()' is good, while the string
/// '())' is not.
/// Return 'Yes' if there's a way to make a good string, and return 'No' otherwise.
/// Examples:
/// >>> match_parens(lst: ["()(", ")"])
/// "Yes"
/// >>> match_parens(lst: [")", ")"])
/// "No"
func match_parens(lst: [String]) -> String {
 // return "Yes" or "No"
    var n = lst.count
    var stack = [0]
    for i in 0..<n {
        if lst[i] == "(" {
            stack.append(i)
        } else if lst[i] == ")" {
            if stack.isEmpty {
                return "No"
            } else {
                stack.pop()
            }
        }
    }
    return "Yes" if stack.isEmpty else "No"
}