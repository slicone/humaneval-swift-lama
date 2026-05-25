
/// brackets is a string of "(" and ")".
/// return true if every opening bracket has a corresponding closing bracket.
/// >>> correct_bracketing(brackets: "(")
/// false
/// >>> correct_bracketing(brackets: "()")
/// true
/// >>> correct_bracketing(brackets: "(()())")
/// true
/// >>> correct_bracketing(brackets: ")(()")
/// false
func correct_bracketing(brackets: String) -> Bool {
 // returns true if brackets are correct
    var stack = [String]()
    for bracket in brackets {
        if bracket == "(" {
            stack.append(bracket)
        } else if bracket == ")" {
            if stack.isEmpty || stack.pop() != "(" {
                return false
            }
        }
    }
    return stack.isEmpty
}