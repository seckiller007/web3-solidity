// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
// Solidity 只允许以下类型为 constant：
// 值类型（uint, int, bool, address, bytesN）。
// 字节数组（bytes 或 string），但 不能是它们的数组（如 string[]）。
contract IntToRoman {
    function intToRoman(uint256 num) public pure returns (string memory) {
        require(num > 0 && num <= 3999, "Number must be between 1 and 3999");
        string[4] memory thousands = ["", "M", "MM", "MMM"];
        string[10] memory hundreds = ["", "C", "CC", "CCC", "CD", "D", "DC", "DCC", "DCCC", "CM"];
        string[10] memory tens = ["", "X", "XX", "XXX", "XL", "L", "LX", "LXX", "LXXX", "XC"];
        string[10] memory ones = ["", "I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX"];

        uint256 thou = num / 1000;
        uint256 hund = (num % 1000) / 100;
        uint256 ten = (num % 100) / 10;
        uint256 one = num % 10;

        return string(abi.encodePacked(
            thousands[thou],
            hundreds[hund],
            tens[ten],
            ones[one]
        ));
    }
}