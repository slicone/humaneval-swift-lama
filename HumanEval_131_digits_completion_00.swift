
/// Given a positive integer n, return the product of the odd digits.
/// Return 0 if all digits are even.
/// For example:
/// >>> digits(n: 1)
/// 1
/// >>> digits(n: 4)
/// 0
/// >>> digits(n: 235)
/// 15
func digits(n: Int) -> Int {
 // Int is a type in Swift
    var product = 1
    var count = 0
    for digit in String(n).repeating("0") { // repeat "0" n times
        if digit.count == 1 { // if the digit is a single digit
            product *= digit.unicode - '0' + 1 // convert to 1-based index, multiply by 1
        } else { // if the digit is a multi-digit number
            if digit.unicode - '0' + 1 >= 0 && digit.unicode - '0' + 1 <= 9 { // if the digit is 1-9
                product *= digit.unicode - '0' + 1 // convert to 1-based index, multiply by 1
            } else { // if the digit is 0
                product = 0 // set product to 0
            }
        }
        count += 1
    }
    return product
}