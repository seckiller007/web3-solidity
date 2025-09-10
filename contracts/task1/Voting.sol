// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract Voting{
//     一个mapping来存储候选人的得票数
// 一个vote函数，允许用户投票给某个候选人
// 一个getVotes函数，返回某个候选人的得票数
// 一个resetVotes函数，重置所有候选人的得票数
    mapping ( string => uint) public votes; // 存储候选人得票数
    string[] public candidates; // 存储候选人列表
    constructor(string[] memory _candidates) {
        candidates = _candidates;
    }
    function vote(string memory _candidate) public {
        votes[_candidate] += 1;
    }
    function getVotes(string memory _candidate) public view returns (uint) {
        return votes[_candidate];
    }
    function resetVotes(string memory _candidate) public {
        votes[_candidate] = 0;
    }
}