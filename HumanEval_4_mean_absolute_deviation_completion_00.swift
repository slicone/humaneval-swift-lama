
/// For a given array of input numbers, calculate Mean Absolute Deviation
/// around the mean of this dataset.
/// Mean Absolute Deviation is the average absolute difference between each
/// element and a centerpoint (mean in this case):
/// MAD = average | x - x_mean |
/// >>> mean_absolute_deviation(numbers: [1.0, 2.0, 3.0, 4.0])
/// 1.0
func mean_absolute_deviation(numbers: [Double]) -> Double {
 // input: array of numbers
    var sum = 0.0
    var count = 0.0
    for num in numbers {
        sum += num
        count += 1
    }
    var mean = sum / count
    var sumAbsoluteDeviation = 0.0
    for num in numbers {
        var deviation = num - mean
        sumAbsoluteDeviation += deviation
    }
    return sumAbsoluteDeviation / count
}