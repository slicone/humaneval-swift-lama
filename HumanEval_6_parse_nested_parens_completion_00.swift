
/// Input to this function is a string represented multiple groups for nested parentheses separated by spaces.
/// For each of the group, output the deepest level of nesting of parentheses.
/// E.g. (()()) has maximum two levels of nesting while ((())) has three.
/// >>> parse_nested_parens(paren_string: "(()()) ((())) () ((())()())")
/// [2, 3, 1, 3]
func parse_nested_parens(paren_string: String) -> [Int] {
 // [level of nesting]
    var stack = [String: Int]()
    var result = [Int]()
    for c in paren_string {
        if c == '(' {
            stack[c] = 0
        } else if c == ')' {
            let level = stack[c] ?? 0
            stack[c] = level + 1
            result.append(level)
        }
    }
    return result
}