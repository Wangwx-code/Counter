// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {Flare} from "src/Flare.sol";

contract SnapshotGasTest is Test {
    uint256 public slot0;
    Flare public flare;
 
    function setUp() public {
        flare = new Flare();
    }
 
    /// Writes to `snapshots/SnapshotGasTest.json` group with name `combinedA`.
    function testSnapshotGas() public {
        vm.startSnapshotGas("combinedA");
        flare.run(256);
        slot0 = 1;
        vm.stopSnapshotGas();
    }
}