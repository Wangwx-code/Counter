// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Flare {
    uint256 public value;

    // 一个会消耗Gas的函数
    function run(uint256 _newValue) external {
        for (uint256 i = 0; i < _newValue; i++) {
            // 模拟一些计算开销
            value = _newValue;
        }
    }
}