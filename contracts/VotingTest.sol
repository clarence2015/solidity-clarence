// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.7.0 <0.9.0;

//投票选举统计合约
contract VotingTest {
    string[3] candidates = ["LiuBei", "GuanYu", "ZhangFei"];
    mapping (string => uint) public votes;

    // 查询候选人得票数
    function voteCount(string memory name) public view returns (uint) {
        return votes[name];
    }

    function vote(string memory name) public returns (bool) {
        bool valid = false;

        for (uint i = 0; i < candidates.length; i++) {
            if (keccak256(bytes(name)) == keccak256(bytes(candidates[i]))) {
                valid = true;
                break;
            }
        }

        if (valid) {
            votes[name] ++;
        }

        return valid;
    }
}