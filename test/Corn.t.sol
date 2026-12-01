// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {Corn} from "../src/Corn.sol";
import {CCorn} from "../src/CCorn.sol";

interface IBUSDT {
    function mint(address to, uint256 _amount) external;
    function burn(address _from, uint256 _amount) external;
}

contract CounterTest is Test {
    Corn public c;
    CCorn public wc;

    function setUp() public {
        c = new Corn();
        wc = new CCorn();
    }

    function testCornMint() public {
        c.mint(address(this), 100);
        assertEq(c.balanceOf(address(this)), 100);
    }

    function testCCornMint() public {
        wc.mint(address(this), 50);
        assertEq(wc.balanceOf(address(this)), 50);
    }

    function testCCornBurn() public {
        wc.mint(address(this), 50);
        wc.burn(address(this), 20);
        assertEq(wc.balanceOf(address(this)), 30);
    }
}
