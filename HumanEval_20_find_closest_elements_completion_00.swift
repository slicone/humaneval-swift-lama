
/// From a supplied array of numbers (of length at least two) select and return two that are the closest to each
/// other and return them in order (smaller number, larger number).
/// >>> find_closest_elements(numbers: [1.0, 2.0, 3.0, 4.0, 5.0, 2.2])
/// (2.0, 2.2)
/// >>> find_closest_elements(numbers: [1.0, 2.0, 3.0, 4.0, 5.0, 2.0])
/// (2.0, 2.0)
func find_closest_elements(numbers: [Double]) -> (Double, Double) {
 // <--- Modified function signature
    if numbers.count < 2 {
        return (nil, nil)
    }
    let minDiff = Double.greatestMagnitude
    let minDiffIndex = 0
    for i in 0..<numbers.count - 1 {
        let diff = numbers[i].absoluteValue - numbers[i + 1].absoluteValue
        if diff < minDiff {
            minDiff = diff
            minDiffIndex = i
        }
    }
    return (numbers[minDiffIndex], numbers[minDiffIndex + 1])
}