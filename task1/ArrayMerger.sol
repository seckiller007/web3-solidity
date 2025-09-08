// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ArrayMerger {
    // 合并两个有序数组，将结果存储在第一个数组中
    // nums1 是目标数组，长度应为 m + n
    // m 是 nums1 中有效元素的数量
    // nums2 是要合并的第二个数组
    // n 是 nums2 中元素的数量
    function merge(
        uint[] memory nums1, 
        uint m, 
        uint[] memory nums2, 
        uint n
    ) public pure returns (uint[] memory) {
        // 检查数组长度是否符合要求
        require(nums1.length == m + n, "nums1 length must be m + n");
        require(nums2.length == n, "nums2 length must be n");
        
        uint p1 = m > 0 ? m - 1 : type(uint).max; // 使用max表示-1的情况
        uint p2 = n > 0 ? n - 1 : type(uint).max;
        uint tail = m + n - 1;
        
        // 创建结果数组，因为memory数组在Solidity中是不可修改长度的
        uint[] memory result = new uint[](m + n);
        
        while (p1 != type(uint).max || p2 != type(uint).max) {
            uint cur;
            
            if (p1 == type(uint).max) {
                // nums1已处理完，取nums2的元素
                cur = nums2[p2];
                p2 = p2 > 0 ? p2 - 1 : type(uint).max;
            } else if (p2 == type(uint).max) {
                // nums2已处理完，取nums1的元素
                cur = nums1[p1];
                p1 = p1 > 0 ? p1 - 1 : type(uint).max;
            } else if (nums1[p1] > nums2[p2]) {
                // nums1当前元素更大，取nums1的元素
                cur = nums1[p1];
                p1 = p1 > 0 ? p1 - 1 : type(uint).max;
            } else {
                // nums2当前元素更大或相等，取nums2的元素
                cur = nums2[p2];
                p2 = p2 > 0 ? p2 - 1 : type(uint).max;
            }
            
            result[tail--] = cur;
            // if (tail > 0) {
            //     tail--;
            // } else {
            //     tail = type(uint).max; // 处理到头部
            // }
        }
        
        return result;
    }
}
