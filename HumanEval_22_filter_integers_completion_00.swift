
/// Filter given array of any swiftthon values only for integers
/// >>> filter_integers(values: ["a", 3.14, 5])
/// [5]
/// >>> filter_integers(values: [1, 2, 3, "abc", [:] as [AnyHashable : AnyHashable], [] as [AnyHashable]])
/// [1, 2, 3]
func filter_integers(values: [AnyHashable]) -> [Int] {
 // assuming AnyHashable is Int
    return values.filter { $0 is Int } // filter out non-integer values
}