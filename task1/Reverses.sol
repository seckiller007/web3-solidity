// SPDX-License-Identifier: MIT
pragma solidity >0.5;
contract WarmUp1{

//   function reverseString(string calldata str) external pure returns(string memory){
//         bytes memory byteStr = bytes(str);
//         uint len = byteStr.length;
//         bytes memory newStr = new bytes(len);
//         for(uint i = len-1; i >0; i--){
//             newStr[len - 1 - i] = byteStr[i];
//         }
//         return string(newStr);
//     }



function reverse(string calldata strs)pure external returns (string memory) {
    bytes memory strBytes = bytes(strs); 
        uint len = strBytes.length; 
         bytes memory newStr = new bytes(len);
    for (uint i=len; i>0; i--){
        newStr[len-i] = strBytes[i-1];
    }
    return string(newStr);
}

// mapping(bytes1 => uint256) private    romanMap;
    

// //如果 x 的数值小于 y 的数值，那么 x 的数值要取相反数。例如 IV 中的 I 相当于 −1，CM 中的 C 相当于 −100。
// function romanToInt(string calldata s) pure external returns (uint ) {
//     initRomanMap();
//     uint256 result = 0;
//     uint ans = 0;
//     for (uint256 i = 0; i < bytes(s).length; i++) {
//         uint x=getValue(romanMap[s[i]]);
//         uint y=getValue(romanMap[s[i+1]]);
//         ans+=x<y?-x:x;
// }
//     return ans+getValue(romanMap[s[bytes(s).length-1]]);
// }
}
