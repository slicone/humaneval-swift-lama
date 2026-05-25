
/// For a given array of integers, return a tuple consisting of a sum and a product of all the integers in an array.
/// Empty sum should be equal to 0 and empty product should be equal to 1.
/// >>> sum_product(numbers: [] as [Int])
/// (0, 1)
/// >>> sum_product(numbers: [1, 2, 3, 4])
/// (10, 24)
func sum_product(numbers: [Int]) -> (Int, Int) {
 // <--- Modified function signature
    var sum = 0
    var product = 1
    for number in numbers {
        sum += number
        product *= number
    }
    return (sum, product)
}