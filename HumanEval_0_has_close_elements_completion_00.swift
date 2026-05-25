
/// Check if in given array of numbers, are any two numbers closer to each other than
/// given threshold.
/// >>> has_close_elements(numbers: [1.0, 2.0, 3.0], threshold: 0.5)
/// false
/// >>> has_close_elements(numbers: [1.0, 2.8, 3.0, 4.0, 5.0, 2.0], threshold: 0.3)
/// true
func has_close_elements(numbers: [Double], threshold: Double) -> Bool {
 // type: (Array<Double>, Double)
    var result = false
    for (i, num1) in numbers.enumerated() {
        for (j, num2) in numbers.enumerated() {
            if i == j {
                continue
            }
            if num1 == num2 {
                continue
            }
            if num1 - num2 < threshold {
                result = true
                break
            }
        }
        if result {
            break
        }
    }
    return result
}