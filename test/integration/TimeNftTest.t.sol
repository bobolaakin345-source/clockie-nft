// SPDX-License-Identifier: MIT
pragma solidity ^0.8.33;

import {Test} from "forge-std/Test.sol";
import {DeployTimeNft} from "../../script/DeployTimeNft.s.sol";
import {TimeNft} from "../../src/TimeNft.sol";
import {IERC721Errors} from "@openzeppelin/contracts/interfaces/draft-IERC6093.sol";

contract TimeNftTest is Test {
    DeployTimeNft public deployer;
    TimeNft public timeNft; 
    address public USER = makeAddr("user");
    string public constant PUG = "ipfs://bafybeiczgve33eflcmnqch74o5aobheaxodgboimqxxaqni674paxhhb4a/5369.jpg";

    function setUp() public {
        deployer = new DeployTimeNft();
        timeNft = deployer.run();
    }

    function testNameIsCorrect() public view {
        string memory expectedName = "Clockie";
        string memory  actualName = timeNft.name();
        assert(keccak256(abi.encodePacked(expectedName)) == keccak256(abi.encodePacked(actualName)));
    }

    function testCanMintAndHaveBalance() public {
        vm.prank(USER);
        timeNft.mintNft(PUG);

        assert(timeNft.balanceOf(USER) == 1);
        assert(keccak256(abi.encodePacked(PUG)) == keccak256(abi.encodePacked(timeNft.tokenURI(0))));
    }

        function _mintAsUser() internal {
        vm.prank(USER);
        timeNft.mintNft(PUG);
    }

    function testMintSetsOwner() public {
        _mintAsUser();
        assertEq(timeNft.ownerOf(0), USER);
    }

    function testMintingTwiceGivesNewIds() public {
        _mintAsUser();

        address user2 = makeAddr("user2");
        vm.prank(user2);
        timeNft.mintNft("ipfs://second");

        assertEq(timeNft.ownerOf(0), USER);
        assertEq(timeNft.ownerOf(1), user2);
        assertEq(timeNft.tokenURI(0), PUG);
        assertEq(timeNft.tokenURI(1), "ipfs://second");
    }

    function testOwnerCanTransfer() public {
        _mintAsUser();
        address receiver = makeAddr("receiver");

        vm.prank(USER);
        timeNft.transferFrom(USER, receiver, 0);

        assertEq(timeNft.ownerOf(0), receiver);
        assertEq(timeNft.balanceOf(USER), 0);
        assertEq(timeNft.balanceOf(receiver), 1);
    }

    function testStrangerCannotTransfer() public {
        _mintAsUser();
        address stranger = makeAddr("stranger");

        vm.expectRevert(
            abi.encodeWithSelector(IERC721Errors.ERC721InsufficientApproval.selector, stranger, 0)
        );
        vm.prank(stranger);
        timeNft.transferFrom(USER, stranger, 0);
    }

    function testApprovedAddressCanTransfer() public {
        _mintAsUser();
        address spender = makeAddr("spender");

        vm.prank(USER);
        timeNft.approve(spender, 0);

        vm.prank(spender);
        timeNft.transferFrom(USER, spender, 0);

        assertEq(timeNft.ownerOf(0), spender);
    }

    function testOwnerOfUnmintedTokenReverts() public {
        vm.expectRevert(
            abi.encodeWithSelector(IERC721Errors.ERC721NonexistentToken.selector, 99)
        );
        timeNft.ownerOf(99);
    }
}