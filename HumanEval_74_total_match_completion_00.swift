
/// Write a function that accepts two arrays of strings and returns the array that has 
/// total number of chars in the all strings of the array less than the other array.
/// if the two arrays have the same number of chars, return the first array.
/// Examples
/// >>> total_match(lst1: [] as [String], lst2: [] as [String])
/// [] as [String]
/// >>> total_match(lst1: ["hi", "admin"], lst2: ["hI", "Hi"])
/// ["hI", "Hi"]
/// >>> total_match(lst1: ["hi", "admin"], lst2: ["hi", "hi", "admin", "project"])
/// ["hi", "admin"]
/// >>> total_match(lst1: ["hi", "admin"], lst2: ["hI", "hi", "hi"])
/// ["hI", "hi", "hi"]
/// >>> total_match(lst1: ["4"], lst2: ["1", "2", "3", "4", "5"])
/// ["4"]
func total_match(lst1: [String], lst2: [String]) -> [String] {
 // Returns the array with total number of chars in the all strings of the array less than the other array
    var total1 = 0
    var total2 = 0
    for s in lst1 {
        total1 += s.length
    }
    for s in lst2 {
        total2 += s.length
    }
    if total1 < total2 {
        return lst1
    } else {
        return lst2
    }
}