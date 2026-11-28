// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {Corn} from "../src/Corn.sol";

contract CounterTest is Test {
    Corn public c;

    function setUp() public {
        c = new Corn();
    }

    function testMint() public {
        c.mint(address(this), 100);
        assertEq(c.balanceOf(address(this)), 100);
    }
}
