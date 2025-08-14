//SPDX-License-Identifier:MIT

pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {DeployOurToken} from "../script/DeployOurToken.s.sol";
import {OurToken} from "../src/OurToken.sol";

contract OurTokenTest is Test{
    OurToken public ourToken;
    DeployOurToken public deployer;
    address John = makeAddr("john");
    address alice = makeAddr("alice");
    uint256 public constant STARTING_BALANCE = 1000 ether;

    function setUp() public {
        deployer = new DeployOurToken();
        ourToken = deployer.run();

        vm.prank(msg.sender);
        ourToken.transfer(John,STARTING_BALANCE);
        
    }

    function testJohnBalance() public {
        assertEq(STARTING_BALANCE, ourToken.balanceOf(John));
    }

    function testAllowance() public{
        uint256 initialAllowance = 1000 ether;

        vm.prank(John); 
        ourToken.approve(alice,initialAllowance);

        uint256 transferAmount = 500 ether;

        vm.prank(alice);
        ourToken.transferFrom(John,alice,transferAmount);

        assertEq(ourToken.balanceOf(alice),transferAmount);
        assertEq(ourToken.balanceOf(John), STARTING_BALANCE-transferAmount);
    }
}