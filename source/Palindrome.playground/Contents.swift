import Foundation

func isPalindrome(_ s: String) -> Bool {
    let lowercased = s.lowercased()
    var left = lowercased.startIndex
    var right = lowercased.index(before: lowercased.endIndex)

    while left < right {
        if !lowercased[left].isLetter && !lowercased[left].isNumber {
            left = lowercased.index(after: left)
        }
        else if !lowercased[right].isLetter && !lowercased[right].isNumber {
            right = lowercased.index(before: right)
        }
        else if lowercased[left] != lowercased[right] {
            return false
        }
        else {
            left = lowercased.index(after: left)
            right = lowercased.index(before: right)
        }
    }
    
    return true
}


