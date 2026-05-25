
/// You have been tasked to write a function that receives 
/// a hexadecimal number as a string and counts the number of hexadecimal 
/// digits that are primes (prime number, or a prime, is a natural number 
/// greater than 1 that is not a product of two smaller natural numbers).
/// Hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F.
/// Prime numbers are 2, 3, 5, 7, 11, 13, 17,...
/// So you have to determine a number of the following digits: 2, 3, 5, 7, 
/// B (=decimal 11), D (=decimal 13).
/// Note: you may assume the input is always correct or empty string, 
/// and symbols A,B,C,D,E,F are always uppercase.
/// Examples:
/// >>> hex_key(num: "AB")
/// 1
/// >>> hex_key(num: "1077E")
/// 2
/// >>> hex_key(num: "ABED1A33")
/// 4
/// >>> hex_key(num: "123456789ABCDEF0")
/// 6
/// >>> hex_key(num: "2020")
/// 2
func hex_key(num: String) -> Int {
 
    var count = 0
    for c in num {
        if c >= 'A' && c <= 'F' {
            count += 1
        } else if c >= 'a' && c <= 'f' {
            count += 1
        } else if c == '2' {
            count += 1
        } else if c == '3' {
            count += 1
        } else if c == '5' {
            count += 1
        } else if c == '7' {
            count += 1
        } else if c == 'B' {
            count += 1
        } else if c == 'D' {
            count += 1
        } else if c == 'F' {
            count += 1
        }
    }
    return count
}