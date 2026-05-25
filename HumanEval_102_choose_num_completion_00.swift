
/// This function takes two positive numbers x and y and returns the
/// biggest even integer number that is in the range [x, y] inclusive. If 
/// there's no such number, then the function should return -1.
/// For example:
/// >>> choose_num(x: 12, y: 15)
/// 14
/// >>> choose_num(x: 13, y: 12)
/// -1
func choose_num(x: Int, y: Int) -> Int {
 // type: (Int, Int) -> Int
    if x > y {
        return -1
    }
    if x == y {
        return x
    }
    var left = x
    var right = y
    while left < right {
        let mid = (left + right) / 2
        if mid * 2 <= x {
            left = mid + 1
        } else {
            right = mid
        }
    }
    return left - 1
}