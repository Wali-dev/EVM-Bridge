// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {BridgeCELO} from "../src/BridgeCELO.sol";
import {Corn} from "../src/Corn.sol";

contract BridgeCELOTest is Test {
    BridgeCELO public bridge;
    Corn public token;

    function setUp() public {
        token = new Corn();
        bridge = new BridgeCELO(address(token));
    }

    function testDepositHappnedOnOtherSide() public {
        bridge.depositHappnedOnOtherSide(msg.sender, 50);
        assertEq(bridge.pendingBalance(msg.sender), 50);
    }

    function testOnlyOwnerDeposit() public {
        // This should work since msg.sender is the deployer (owner)
        bridge.depositHappnedOnOtherSide(msg.sender, 100);
        assertEq(bridge.pendingBalance(msg.sender), 100);
    }
}
