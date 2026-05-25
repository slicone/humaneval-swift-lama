
/// Given a positive floating point number, it can be decomposed into
/// and integer part (largest integer smaller than given number) and decimals
/// (leftover part always smaller than 1).
/// Return the decimal part of the number.
/// >>> truncate_number(number: 3.5)
/// 0.5
func truncate_number(number: Double) -> Double {
 // <--- Modified function signature
    var multiplier = 1.0
    var integerPart = 0
    var decimalPart = 0.0
    while multiplier <= number {
        multiplier *= 10
        integerPart += multiplier
        decimalPart += (number - integerPart) / multiplier
    }
    return decimalPart
}