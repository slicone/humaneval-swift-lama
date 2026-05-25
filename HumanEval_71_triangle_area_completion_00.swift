
/// Given the lengths of the three sides of a triangle. Return the area of
/// the triangle rounded to 2 decimal points if the three sides form a valid triangle. 
/// Otherwise return -1
/// Three sides make a valid triangle when the sum of any two sides is greater 
/// than the third side.
/// Example:
/// >>> triangle_area(a: 3, b: 4, c: 5)
/// 6.0
/// >>> triangle_area(a: 1, b: 2, c: 10)
/// -1
func triangle_area(a: Int, b: Int, c: Int) -> Double {
 // type annotations
    if a + b <= c || a + c <= b || b + c <= a {
        return -1
    }
    if a == b && b == c {
        return (a * a + b * b + c * c) / 2.0
    }
    let s = (a + b + c) / 2.0
    return sqrt(s * (s - a) * (s - b) * (s - c))
}