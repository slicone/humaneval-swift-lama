
/// Given array of numbers (of at least two elements), apply a linear transform to that array,
/// such that the smallest number will become 0 and the largest will become 1
/// >>> rescale_to_unit(numbers: [1.0, 2.0, 3.0, 4.0, 5.0])
/// [0.0, 0.25, 0.5, 0.75, 1.0]
func rescale_to_unit(numbers: [Double]) -> [Double] {
 // returns an array of doubles
    var res = [Double]()
    for num in numbers {
        res.append(num / max(numbers))
    }
    return res
}