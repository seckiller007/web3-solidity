// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract BinarySearch{
    // 题目描述：在一个有序数组中查找目标值。
    // 返回目标值的索引，如果目标值不存在则返回-1。
    function binarySearch(uint256[] memory nums, uint256 target) public pure returns (uint256) {
        uint256 left = 0;
        uint256 right = nums.length - 1;
        if(nums.length == 0||nums[left] > target || nums[right] < target){
            return type(uint256).max;
        }
        while (left <= right) {
            uint256 mid = left + (right - left) /2;
            if (nums[mid] == target) {
                return mid;
            } else if (nums[mid] < target) {
                left = mid + 1;
            } else {
                right = mid - 1;
            }
        }
        return type(uint256).max;
    }
}