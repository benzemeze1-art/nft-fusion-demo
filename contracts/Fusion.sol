// contracts/Fusion.sol
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Fusion {
    event Fused(uint256 a, uint256 b, uint256 newId);
    function fuse(uint256 a, uint256 b) external {
        uint256 newId = uint256(keccak256(abi.encodePacked(a, b, msg.sender)));
        emit Fused(a, b, newId);
    }
}
