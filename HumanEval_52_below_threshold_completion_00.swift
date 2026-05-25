
/// Return true if all numbers in the array l are below threshold t.
/// >>> below_threshold(l: [1, 2, 4, 10], t: 100)
/// true
/// >>> below_threshold(l: [1, 20, 4, 10], t: 5)
/// false
func below_threshold(l: [Int], t: Int) -> Bool {
 // <--- modified function signature
    return l.all { $0 < t }
}