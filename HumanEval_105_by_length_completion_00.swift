
/// Given an array of integers, sort the integers that are between 1 and 9 inclusive,
/// reverse the resulting array, and then replace each digit by its corresponding name from
/// "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine".
/// For example:
/// >>> by_length(arr: [2, 1, 1, 4, 5, 8, 2, 3])
/// ["Eight", "Five", "Four", "Three", "Two", "Two", "One", "One"]
/// If the array is empty, return an empty array:
/// >>> by_length(arr: [] as [Int])
/// [] as [String]
/// If the array has any strange number ignore it:
/// >>> by_length(arr: [1, -1, 55])
/// ["One"]
func by_length(arr: [Int]) -> [String] {
 // type: [Int]
    var result = []
    var count = 0
    for num in arr {
        if num > 9 {
            count += 1
        }
    }
    if count == 0 {
        return result
    }
    if count == 1 {
        result.append("One")
        return result
    }
    var arr2 = arr
    var arr3 = arr
    var arr4 = arr
    var arr5 = arr
    var arr6 = arr
    var arr7 = arr
    var arr8 = arr
    var arr9 = arr
    for i in 0..<arr.count {
        if arr[i] > 9 {
            arr2[i] = String(arr2[i])
            arr3[i] = String(arr3[i])
            arr4[i] = String(arr4[i])
            arr5[i] = String(arr5[i])
            arr6[i] = String(arr6[i])
            arr7[i] = String(arr7[i])
            arr8[i] = String(arr8[i])
            arr9[i] = String(arr9[i])
        }
    }
    for i in 0..<arr.count {
        if arr[i] <= 9 {
            result.append(arr[i])
        }
    }
    for i in 0..<arr.count {
        if arr[i] > 9 {
            result.append(String(arr[i]))
        }
    }
    for i in 0..<arr.count {
        if arr[i] <= 9 {
            result.append(arr[i])
        }
    }
    for i in 0..<arr.count {
        if arr[i] > 9 {
            result.append(String(arr[i]))
        }
    }
    return result
}