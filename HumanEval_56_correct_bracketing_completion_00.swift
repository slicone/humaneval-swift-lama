
/// brackets is a string of "<" and ">".
/// return true if every opening bracket has a corresponding closing bracket.
/// >>> correct_bracketing(brackets: "<")
/// false
/// >>> correct_bracketing(brackets: "<>")
/// true
/// >>> correct_bracketing(brackets: "<<><>>")
/// true
/// >>> correct_bracketing(brackets: "><<>")
/// false
func correct_bracketing(brackets: String) -> Bool {
 // <--- changed to return type
    var stack = [String: Int]()
    for bracket in brackets {
        if bracket == "<" {
            stack[stack.last! ?? 0] = 1
        } else if bracket == ">" {
            if let index = stack.last?.key {
                stack[index] = stack[index] ?? 0
            }
            stack.removeLast()
        }
    }
    return stack.isEmpty
}