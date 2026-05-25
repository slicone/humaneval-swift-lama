
/// You are given a string s.
/// Your task is to check if the string is hapswift or not.
/// A string is hapswift if its length is at least 3 and every 3 consecutive letters are distinct
/// For example:
/// >>> is_happy(s: "a")
/// false
/// >>> is_happy(s: "aa")
/// false
/// >>> is_happy(s: "abcd")
/// true
/// >>> is_happy(s: "aabb")
/// false
/// >>> is_happy(s: "adb")
/// true
/// >>> is_happy(s: "xyy")
/// false
func is_happy(s: String) -> Bool {
 // 1
    var n = s.count
    var count = Array(repeating: 0, count: n)
    for i in 0..<n {
        count[i] = s[i].count
    }
    for i in 0..<n-2 {
        if count[i] == 1 || count[i+1] == 1 || count[i+2] == 1 {
            return false
        }
    }
    return true
}