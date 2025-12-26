// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

error Unauthorized();

contract OwnerUpOnly {
    address public immutable OWNER;
    uint256 public count;

    constructor() {
        OWNER = msg.sender;
    }

    function increment() external {
        if (msg.sender != OWNER) {
            revert Unauthorized();
        }
        count++;
    }
}
