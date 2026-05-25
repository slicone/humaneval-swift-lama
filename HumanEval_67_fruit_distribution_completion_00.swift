
/// In this task, you will be given a string that represents a number of apples and oranges 
/// that are distributed in a basket of fruit this basket contains 
/// apples, oranges, and mango fruits. Given the string that represents the total number of 
/// the oranges and apples and an integer that represent the total number of the fruits 
/// in the basket return the number of the mango fruits in the basket.
/// for examble:
/// >>> fruit_distribution(s: "5 apples and 6 oranges", n: 19)
/// 8
/// >>> fruit_distribution(s: "0 apples and 1 oranges", n: 3)
/// 2
/// >>> fruit_distribution(s: "2 apples and 3 oranges", n: 100)
/// 95
/// >>> fruit_distribution(s: "100 apples and 1 oranges", n: 120)
/// 19
func fruit_distribution(s: String, n: Int) -> Int {
 // returns the number of mango fruits
    var apples = 0
    var oranges = 0
    var mango = 0
    for (i in 0..<s.count) {
        if (s[i] == 'a' && i < s.count - 1 && s[i + 1] == 'p') {
            apples += 1
        } else if (s[i] == 'o' && i < s.count - 1 && s[i + 1] == 'r') {
            oranges += 1
        } else if (s[i] == 'm') {
            mango += 1
        }
    }
    return mango
}