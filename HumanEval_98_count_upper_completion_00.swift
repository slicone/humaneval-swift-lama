
/// Given a string s, count the number of uppercase vowels in even indices.
/// For example:
/// >>> count_upper(s: "aBCdEf")
/// 1
/// >>> count_upper(s: "abcdefg")
/// 0
/// >>> count_upper(s: "dBBE")
/// 0
func count_upper(s: String) -> Int {
 // Int is the type of the return value
    var count = 0
    for (i, c) in s.enumerated() {
        if i % 2 == 0 {
            if c.isUpper() {
                count++
            }
        }
    }
    return count
}