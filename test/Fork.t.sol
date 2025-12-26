// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";

contract ForkTest is Test {
    uint256 mainnetFork;
    uint256 sepoliaFork;

    function setUp() public {
        string memory mainnetRpcUrl = vm.envString("MAINNET_RPC_URL");
        string memory sepoliaRpcUrl = vm.envString("SEPOLIA_RPC_URL");

        mainnetFork = vm.createFork(mainnetRpcUrl);
        sepoliaFork = vm.createFork(sepoliaRpcUrl);
    }

    function testForkIdDiffer() public {
        assert(mainnetFork != sepoliaFork);
    }

    function testCanSelectFork() public {
        vm.selectFork(mainnetFork);
        assertEq(vm.activeFork(), mainnetFork);
    }

    function testCanSwitchForks() public {
        vm.selectFork(mainnetFork);
        assertEq(vm.activeFork(), mainnetFork);

        vm.selectFork(sepoliaFork);
        assertEq(vm.activeFork(), sepoliaFork);
    }

    function testCreatePersistentContract() public {
        vm.selectFork(sepoliaFork);
        SimpleStorageContract simple = new SimpleStorageContract();
        simple.set(100);
        assertEq(simple.value(), 100);

        vm.makePersistent(address(simple));
        assert(vm.isPersistent(address(simple)));

        vm.selectFork(mainnetFork);
        assert(vm.isPersistent(address(simple)));

        assertEq(simple.value(), 100);
    }
}

contract SimpleStorageContract {
    uint256 public value;

    function set(uint256 _value) public {
        value = _value;
    }
}
