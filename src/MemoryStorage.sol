// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

contract MemoryStorage {
    uint256 public myStorageSlot = 0x11223344556677889900aabbccddeeff00112233445566778899aabbccddeeff;

    function writeToMemory() external pure returns (bytes32 wordAt0) {
        assembly {
            // Write to memory at offset 0
            mstore(0x00, 0xaabbccddeeff00112233445566778899)
            wordAt0 := mload(0x00) // Load the 32-byte word from memory
        }
    }
}
