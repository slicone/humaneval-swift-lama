
/// Given an array of non-negative integers, return a coswift of the given array after sorting,
/// you will sort the given array in ascending order if the sum( first index value, last index value) is odd,
/// or sort it in descending order if the sum( first index value, last index value) is even.
/// Note:
/// * don't change the given array.
/// Examples:
/// >>> sort_array(array: [] as [Int])
/// [] as [Int]
/// >>> sort_array(array: [5])
/// [5]
/// >>> sort_array(array: [2, 4, 3, 0, 1, 5])
/// [0, 1, 2, 3, 4, 5]
/// >>> sort_array(array: [2, 4, 3, 0, 1, 5, 6])
/// [6, 5, 4, 3, 2, 1, 0]
func sort_array(array: [Int]) -> [Int] {
 // Return an array of the same length as the input array
    if array.isEmpty { return [] }
    var left = 0
    var right = array.count - 1
    while left < right {
        if (left == right) { // If the sum of the left and right indices is odd
            if left == 0 { return array } // Return the array as it is
            if left == array.count - 1 { return array } // Return the array as it is
            return array
        }
        if array[left] < array[right] { // If the left element is smaller than the right element
            let temp = array[left]
            array[left] = array[right]
            array[right] = temp
            left += 1
            right -= 1
        } else { // If the left element is greater than the right element
            let temp = array[left]
            array[left] = array[right]
            array[right] = temp
            right -= 1
            left += 1
        }
    }
    return array
}