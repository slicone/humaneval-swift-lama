
/// Find how many times a given substring can be found in the original string. Count overlaping cases.
/// >>> how_many_times(string: "", substring: "a")
/// 0
/// >>> how_many_times(string: "aaa", substring: "a")
/// 3
/// >>> how_many_times(string: "aaaa", substring: "aa")
/// 3
func how_many_times(string: String, substring: String) -> Int {
 // Int is the type of the return value
    var count = 0
    var i = 0
    while i < string.length {
        if string[i] == substring[0] {
            var j = i
            while j < string.length && string[j] == substring[1] {
                j += 1
            }
            count += j - i
            i = j + 1
        } else {
            i += 1
        }
    }
    return count
}