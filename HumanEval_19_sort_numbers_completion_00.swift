
/// Input is a space-delimited string of numberals from 'zero' to 'nine'.
/// Valid choices are 'zero', 'one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight' and 'nine'.
/// Return the string with numbers sorted from smallest to largest
/// >>> sort_numbers(numbers: "three one five")
/// "one three five"
func sort_numbers(numbers: String) -> String {
 // <--- Modified function signature
    var numbers = numbers.trim()
    var numbersArray = Array(numbers)
    numbersArray.sort()
    return numbersArray.join(" ")
}