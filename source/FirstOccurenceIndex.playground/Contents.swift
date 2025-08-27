import UIKit

func strStr(_ haystack: String, _ needle: String) -> Int {
    let lps = generateLps(needle: needle)
    
    let n = haystack.count
    let m = needle.count

    var i = 0
    var j = 0

    while i < n {
        let iIndex = haystack.index(haystack.startIndex, offsetBy: i)
        let jIndex = needle.index(needle.startIndex, offsetBy: j)

        if haystack[iIndex] == needle[jIndex] {
            i = i + 1
            j = j + 1

            if j == m {
                return i - j
            }
        } else if j != 0 {
            j = lps[j - 1]
        } else {
            i = i + 1
        }

    }

    return -1
}

func generateLps(needle: String) -> [Int] {
    // [0, 1, 2, 3]  "AAAA"
    var i = 1
    var p = 0

    var lps = Array(repeating: 0, count: needle.count)

    while i < needle.count {
        let iIndex = needle.index(needle.startIndex, offsetBy: i)
        let pIndex = needle.index(needle.startIndex, offsetBy: p)

        if needle[iIndex] == needle[pIndex] {
            p = p + 1
            lps[i] = p
            i = i + 1
        } else if p != 0 {
            p = lps[p - 1]
        } else {
            i = i + 1
        }
    }

    return lps
}


let result = strStr("abcdabcdabcd", "bcda")
print(result)

