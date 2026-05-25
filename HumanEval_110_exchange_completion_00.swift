
/// In this problem, you will implement a function that takes two arrays of numbers,
/// and determines whether it is possible to perform an exchange of elements
/// between them to make lst1 an array of only even numbers.
/// There is no limit on the number of exchanged elements between lst1 and lst2.
/// If it is possible to exchange elements between the lst1 and lst2 to make
/// all the elements of lst1 to be even, return "YES".
/// Otherwise, return "NO".
/// For example:
/// >>> exchange(lst1: [1, 2, 3, 4], lst2: [1, 2, 3, 4])
/// "YES"
/// >>> exchange(lst1: [1, 2, 3, 4], lst2: [1, 5, 3, 4])
/// "NO"
/// It is assumed that the input arrays will be non-empty.
func exchange(lst1: [Int], lst2: [Int]) -> String {
 // Returns "YES" or "NO"
    var even1 = 0
    var even2 = 0
    for num in lst1 {
        if num % 2 == 0 {
            even1 += 1
        }
    }
    for num in lst2 {
        if num % 2 == 0 {
            even2 += 1
        }
    }
    if even1 == even2 {
        return "YES"
    } else {
        return "NO"
    }
}