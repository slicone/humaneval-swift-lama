
/// Given length of a side and high return area for a triangle.
/// >>> triangle_area(a: 5, h: 3)
/// 7.5
func triangle_area(a: Int, h: Int) -> Double {
 // <--- Modified function signature
    // Calculate the area of the triangle using the formula: area = 0.5 * base * height
    // Since we don't have the base, we'll use the given side length as the base
    return 0.5 * a * h
}