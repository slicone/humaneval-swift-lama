
/// Your task is to implement a function that will simplify the expression
/// x * n. The function returns true if x * n evaluates to a whole number and false
/// otherwise. Both x and n, are string representation of a fraction, and have the following format,
/// <numerator>/<denominator> where both numerator and denominator are positive whole numbers.
/// You can assume that x, and n are valid fractions, and do not have zero as denominator.
/// >>> simplify(x: "1/5", n: "5/1")
/// true
/// >>> simplify(x: "1/6", n: "2/1")
/// false
/// >>> simplify(x: "7/10", n: "10/2")
/// false
func simplify(x: String, n: String) -> Bool {
 // returns true if x * n is a whole number, false otherwise
    var numerator = x.components(separatedBy: "/").first!
    var denominator = x.components(separatedBy: "/").last!
    var numeratorInt = Int(numerator)!
    var denominatorInt = Int(denominator)!
    var product = numeratorInt * denominatorInt
    return product == Int(product)
}