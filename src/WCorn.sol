// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "node_modules/@openzeppelin/contracts/access/Ownable.sol";

contract WCorn is ERC20, Ownable {
    constructor() ERC20("WCorn", "WCORN") Ownable(msg.sender) {}

    function mint(address _to, uint256 value) public {
        _mint(_to, value);
    }

    function burn(address _to, uint256 value) public {
        _burn(_to, value);
    }
}
