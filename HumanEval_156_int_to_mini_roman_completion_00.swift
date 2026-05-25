
/// Given a positive integer, obtain its roman numeral equivalent as a string,
/// and return it in lowercase.
/// Restrictions: 1 <= num <= 1000
/// Examples:
/// >>> int_to_mini_roman(number: 19)
/// "xix"
/// >>> int_to_mini_roman(number: 152)
/// "clii"
/// >>> int_to_mini_roman(number: 426)
/// "cdxxvi"
func int_to_mini_roman(number: Int) -> String {
 // Introduce a new function
    var romanNumerals: [String] = ["m", "cm", "d", "cd", "c", "xc", "l", "xl", "x", "ix", "v", "iv", "i"]
    var romanNumeralsMap: [Int, String] = [1000, "m", 900, "cm", 500, "d", 400, "cd", 100, "c", 90, "xc", 50, "l", 40, "xl", 10, "x", 9, "ix", 5, "v", 4, "iv", 1]
    var result: String = ""
    var i: Int = 0
    while i < number {
        for j in 0..<romanNumeralsMap.count {
            if number >= romanNumeralsMap[j] {
                result += romanNumerals[j]
                number -= romanNumeralsMap[j]
            }
        }
        i += 1
    }
    return result
}