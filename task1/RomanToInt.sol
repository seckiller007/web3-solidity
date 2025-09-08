// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
// 若函数被声明为 view 或 pure 却实际修改 / 读取了状态，编译时会报错。
// 调用 view 或 pure 函数不会消耗 gas（除非在交易中被间接调用，如通过非 view/pure 函数触发）。
// Solidity 0.5.0 及以上版本强制要求显式声明状态修饰符，增强了代码的可读性和安全性。
// 状态变量默认用 storage，无需显式声明。
// 函数内的局部引用类型（字符串、数组等）用 memory。
// external 函数的参数优先用 calldata（尤其是大数据），节省 gas。
// 避免在函数中频繁复制 storage 变量到 memory，会增加 gas 消耗
contract RomanToIntConverter {
    function romanToInt(string calldata s) external pure returns (uint256) {
        uint256 result = 0;
        bytes memory strBytes = bytes(s);
        uint256 len = strBytes.length;

        for (uint256 i = 0; i < len; i++) {
            uint256 current = _getRomanValue(strBytes[i]);
            //如果 current 的数值小于 next 的数值，那么 current 的数值要取相反数。例如 IV 中的 I 相当于 −1，CM 中的 C 相当于 −100
            if (i < len - 1) {
                uint256 next = _getRomanValue(strBytes[i + 1]);
                if (current < next) {
                    result -= current;
                } else {
                    result += current;
                }
            } else {
                result += current;
            }
        }
        return result;
    }

    function _getRomanValue(bytes1 romanChar) private pure returns (uint256) {
        if (romanChar == 'I') return 1;
        if (romanChar == 'V') return 5;
        if (romanChar == 'X') return 10;
        if (romanChar == 'L') return 50;
        if (romanChar == 'C') return 100;
        if (romanChar == 'D') return 500;
        if (romanChar == 'M') return 1000;
        revert("Invalid Roman numeral");
    }
}