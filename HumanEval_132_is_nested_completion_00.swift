
/// Create a function that takes a string as input which contains only square brackets.
/// The function should return true if and only if there is a valid subsequence of brackets 
/// where at least one bracket in the subsequence is nested.
/// >>> is_nested(string: "[[]]")
/// true
/// >>> is_nested(string: "[]]]]]]][[[[[]")
/// false
/// >>> is_nested(string: "[][]")
/// false
/// >>> is_nested(string: "[]")
/// false
/// >>> is_nested(string: "[[][]]")
/// true
/// >>> is_nested(string: "[[]][[")
/// true
func is_nested(string: String) -> Bool {
 // Changed the return type to Bool
    var stack = [String: Int]()
    for (i, c) in string.enumerated() {
        if c == '[' {
            stack[i] = 1
        } else if c == ']' {
            if stack.isEmpty || stack.last?.value == 0 {
                return false
            }
            stack[i] = -1
        }
    }
    return stack.isEmpty
}