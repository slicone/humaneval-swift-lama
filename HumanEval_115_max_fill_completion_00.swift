
/// You are given a rectangular grid of wells. Each row represents a single well,
/// and each 1 in a row represents a single unit of water.
/// Each well has a corresponding bucket that can be used to extract water from it, 
/// and all buckets have the same capacity.
/// Your task is to use the buckets to empty the wells.
/// Output the number of times you need to lower the buckets.
/// Example 1:
/// >>> max_fill(grid: [[0, 0, 1, 0], [0, 1, 0, 0], [1, 1, 1, 1]], capacity: 1)
/// 6
/// Example 2:
/// >>> max_fill(grid: [[0, 0, 1, 1], [0, 0, 0, 0], [1, 1, 1, 1], [0, 1, 1, 1]], capacity: 2)
/// 5
/// Example 3:
/// >>> max_fill(grid: [[0, 0, 0], [0, 0, 0]], capacity: 5)
/// 0
/// Constraints:
/// * all wells have the same length
/// * 1 <= grid.length <= 10^2
/// * 1 <= grid[:,1].length <= 10^2
/// * grid[i][j] -> 0 | 1
/// * 1 <= capacity <= 10
func max_fill(grid: [[Int]], capacity: Int) -> Int {
 // Int: capacity
    var rows = grid.count
    var cols = grid[0].count
    var buckets = Array(repeating: 0, count: rows * cols)
    var max = 0
    for (row in 0..<rows) {
        for (col in 0..<cols) {
            if (grid[row][col] == 1) {
                buckets[row * cols + col] = capacity
            }
        }
    }
    for (row in 0..<rows) {
        for (col in 0..<cols) {
            if (buckets[row * cols + col] > 0) {
                buckets[row * cols + col] -= 1
                max = max.max(maxFill(buckets, capacity))
            }
        }
    }
    return max
}