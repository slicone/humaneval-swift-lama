
/// Write a function which sorts the given array of integers
/// in ascending order according to the sum of their digits.
/// Note: if there are several items with similar sum of their digits,
/// order them based on their index in original array.
/// For example:
/// >>> order_by_points(nums: [1, 11, -1, -11, -12])
/// [-1, -11, 1, -12, 11]
/// >>> order_by_points(nums: [] as [Int])
/// [] as [Int]
func order_by_points(nums: [Int]) -> [Int] {
 // return sorted array
    nums.sort { self, other in
        let sum1 = self.reduce(0, +) { $0 + $1 }
        let sum2 = other.reduce(0, +) { $0 + $1 }
        return sum1 < sum2 ? self : other
    }
    return nums
}