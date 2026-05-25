
/// Write a function that takes an integer a and returns true 
/// if this ingeger is a cube of some integer number.
/// Note: you may assume the input is always valid.
/// Examples:
/// >>> iscube(a: 1)
/// true
/// >>> iscube(a: 2)
/// false
/// >>> iscube(a: -1)
/// true
/// >>> iscube(a: 64)
/// true
/// >>> iscube(a: 0)
/// true
/// >>> iscube(a: 180)
/// false
func iscube(a: Int) -> Bool {
 // returns true if a is a cube of some integer number
    if a < 0 { // if a is negative, it can be a cube of some negative integer
        return false
    }
    var root = Int(sqrt(a)) // calculate the square root of a
    for i in 1...root { // check if a is a perfect cube
        if a == (i * i * i) { // if a is a perfect cube, return true
            return true
        }
    }
    return false // if no perfect cube is found, return false
}