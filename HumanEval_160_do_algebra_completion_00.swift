
/// Given two arrays operator, and operand. The first array has basic algebra operations, and 
/// the second array is an array of integers. Use the two given arrays to build the algebric 
/// expression and return the evaluation of this expression.
/// The basic algebra operations:
/// Addition ( + ) 
/// Subtraction ( - ) 
/// Multiplication ( * ) 
/// Floor division ( // ) 
/// Exponentiation ( ** ) 
/// Example:
/// operator['+', '*', '-']
/// array = [2, 3, 4, 5]
/// result = 2 + 3 * 4 - 5
/// => result = 9
/// Note:
/// The length of operator array is equal to the length of operand array minus one.
/// Operand is an array of of non-negative integers.
/// Operator array has at least one operator, and operand array has at least two operands.
func do_algebra(operator: [String], operand: [Int]) -> Int {
 // Returns the evaluation of the expression
    if operator.count != operand.count - 1 {
        return -1
    }
    var result = 0
    for i in 0..<operator.count - 1 {
        let op = operator[i]
        let operand1 = operand[i]
        let operand2 = operand[i + 1]
        switch op {
        case "+":
            result += operand1 + operand2
        case "-":
            result -= operand1 + operand2
        case "*":
            result *= operand1 * operand2
        case "/":
            if operand2 == 0 {
                return -1
            }
            result /= operand2
        case "**":
            result = pow(operand1, operand2)
        default:
            return -1
        }
    }
    return result
}