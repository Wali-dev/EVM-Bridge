// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "node_modules/@openzeppelin/contracts/access/Ownable.sol";

contract Corn is ERC20, Ownable {
    constructor() ERC20("Corn", "CORN") Ownable(msg.sender) {}

    function mint(address _to, uint256 value) public onlyOwner {
        _mint(_to, value);
    }
}
