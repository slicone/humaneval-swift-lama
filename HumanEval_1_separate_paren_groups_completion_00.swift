
/// Input to this function is a string containing multiple groups of nested parentheses. Your goal is to
/// separate those group into separate strings and return the array of those.
/// Separate groups are balanced (each open brace is properly closed) and not nested within each other
/// Ignore any spaces in the input string.
/// >>> separate_paren_groups(paren_string: "( ) (( )) (( )( ))")
/// ["()", "(())", "(()())"]
func separate_paren_groups(paren_string: String) -> [String] {
 // Return an array of strings
    var stack: [String] = []
    var result: [String] = []
    var openBrace = 0
    var closeBrace = 0
    for c in paren_string {
        if c == '(' {
            stack.append(c)
            openBrace += 1
        } else if c == ')' {
            if openBrace > 0 {
                stack.append(c)
                openBrace -= 1
            } else {
                while let last = stack.last {
                    if last == '(' {
                        closeBrace += 1
                    } else if last == ')' {
                        break
                    }
                    result.append(last)
                }
                stack.pop()
            }
        }
    }
    while let last = stack.last {
        if last == '(' {
            closeBrace += 1
        } else if last == ')' {
            break
        }
        result.append(last)
    }
    return result
}