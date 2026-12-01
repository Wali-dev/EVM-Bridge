// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {BridgeETH} from "../src/BridgeETH.sol";
import {Corn} from "../src/Corn.sol";

contract BridgeETHTest is Test {
    BridgeETH public bridge;
    Corn public token;

    function setUp() public {
        token = new Corn();
        bridge = new BridgeETH(address(token));
    }

    function testLock() public {
        // Mint tokens first so we have balance
        token.mint(address(this), 100);
        // Approve bridge to spend tokens
        token.approve(address(bridge), 50);
        // Now lock tokens
        bridge.lock(token, 50);
        assertEq(token.balanceOf(address(this)), 50);
    }

    function testBurnedHappnedOnOtherSide() public {
        bridge.burnedOnOtherSide(msg.sender, 75);
        assertEq(bridge.pendingBalance(msg.sender), 75);
    }
}