
/// Check if two words have the same characters.
/// >>> same_chars(s0: "eabcdzzzz", s1: "dddzzzzzzzddeddabc")
/// true
/// >>> same_chars(s0: "abcd", s1: "dddddddabc")
/// true
/// >>> same_chars(s0: "dddddddabc", s1: "abcd")
/// true
/// >>> same_chars(s0: "eabcd", s1: "dddddddabc")
/// false
/// >>> same_chars(s0: "abcd", s1: "dddddddabce")
/// false
/// >>> same_chars(s0: "eabcdzzzz", s1: "dddzzzzzzzddddabc")
/// false
func same_chars(s0: String, s1: String) -> Bool {
 // same_chars function
    return s0 == s1
}