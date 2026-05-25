
extension Int: Error {}
        
/// You are given two positive integers n and m, and your task is to compute the
/// average of the integers from n through m (including n and m). 
/// Round the answer to the nearest integer and convert that to binary.
/// If n is greater than m, return -1.
/// Example:
/// >>> rounded_avg(n: 1, m: 5)
/// .success("0b11")
/// >>> rounded_avg(n: 7, m: 5)
/// .failure(-1)
/// >>> rounded_avg(n: 10, m: 20)
/// .success("0b1111")
/// >>> rounded_avg(n: 20, m: 33)
/// .success("0b11010")
func rounded_avg(n: Int, m: Int) -> Result<String, Int> {
    
    guard m > n else { return .failure(-1) }
    guard m != n else { return .success("0b0") }
    let sum = (n + m) / 2 * (n - m + 1)
    return .success(String(format: "%b", sum))
}