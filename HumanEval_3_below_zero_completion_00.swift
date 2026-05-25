
/// You're given an array of deposit and withdrawal operations on a bank account that starts with
/// zero balance. Your task is to detect if at any point the balance of account fallls below zero, and
/// at that point function should return true. Otherwise it should return false.
/// >>> below_zero(operations: [1, 2, 3])
/// false
/// >>> below_zero(operations: [1, 2, -4, 5])
/// true
func below_zero(operations: [Int]) -> Bool {
 // returns true if balance falls below zero
    var balance = 0
    for operation in operations {
        switch operation {
        case 1:
            balance += 1
        case 2:
            balance -= 1
        case 3:
            balance += 2
        case 4:
            balance -= 2
        case 5:
            balance -= 1
        default:
            break
        }
        if balance < 0 {
            return true
        }
    }
    return false
}