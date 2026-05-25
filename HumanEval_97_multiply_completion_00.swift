
/// Complete the function that takes two integers and returns 
/// the product of their unit digits.
/// Assume the input is always valid.
/// Examples:
/// >>> multiply(a: 148, b: 412)
/// 16
/// >>> multiply(a: 19, b: 28)
/// 72
/// >>> multiply(a: 2020, b: 1851)
/// 0
/// >>> multiply(a: 14, b: -15)
/// 20
func multiply(a: Int, b: Int) -> Int {
 // Complete the function
    var product = 0
    var carry = 0
    
    for i in 0...2 {
        var digit = (a * b) % 10 + carry
        product += digit
        carry = digit / 10
    }
    
    if carry > 0 {
        product += carry
    }
    
    return product
}