// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/MemoryStorage.sol";

contract MemoryStorageTest is Test {
    MemoryStorage ms;

    function setUp() public {
        ms = new MemoryStorage();
    }

    function testStorageRead() public {
        // Reads storage at slot 0 (where myStorageSlot is stored)
        ms.writeToMemory(); // Ensure the contract is initialized
        bytes32 storageVal = vm.load(address(ms), bytes32(uint256(1)));
        emit log_named_bytes32("Storage slot 0 value", storageVal);
    }

    function testMemoryWrite() public {
        // Call function that writes to memory and returns the word at mem[0]
        bytes32 memoryWord = ms.writeToMemory();
        emit log_named_bytes32("Memory word at mem[0]", memoryWord);
    }
}
