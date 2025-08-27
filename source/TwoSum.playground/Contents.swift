import Foundation

func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
    var map = [Int: Int]() // value → index mapping
    
    for (i, num) in nums.enumerated() {
        let complement = target - num
        if let index = map[complement] {
            return [index, i]
        }
        map[num] = i
    }
    
    return []
}

func twoSumSorted(_ nums: [Int], _ target: Int) -> [Int] {
    var left = 0
    var right = nums.count - 1
    
    while left < right {
        let sum = nums[left] + nums[right]
        
        if sum == target {
            return [left, right]  // return indices
        } else if sum < target {
            left += 1
        } else {
            right -= 1
        }
    }
    
    return []
}

final class TwoSum {
    private var numCounts = [Int: Int]() // number → count
    
    func add(_ number: Int) {
        numCounts[number, default: 0] += 1
    }
    
    func find(_ value: Int) -> Bool {
        for (num, count) in numCounts {
            let complement = value - num
            if complement != num {
                if numCounts[complement] != nil {
                    return true
                }
            } else {
                // If complement == num, need at least 2 occurrences
                if count > 1 {
                    return true
                }
            }
        }
        return false
    }
}


