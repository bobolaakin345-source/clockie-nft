// SPDX-License-Identifier: MIT
pragma solidity ^0.8.33;

import {Test, console} from "forge-std/Test.sol";
import {DeployCloockMoodNft} from "../../script/DeployCloockMoodNft.s.sol";

contract DeployCloockMoodNftTest is Test {
    DeployCloockMoodNft public deployer;
    DeployCloockMoodNft  public deploy;

    function setUp() public {
        deployer = new DeployCloockMoodNft();
    }

    function testConvertSvgToUri() public view {
        string memory expectedUri = "data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI1MDAiIGhlaWdodD0iNjAwIj4gPHRleHQgeD0iMiIgeT0iMTgiIGZpbGw9Im9yYW5nZSI+IHdvdyEgSSBsb3ZlIHRoaXMhIDwvdGV4dD4gPC9zdmc+";
        string memory svg = '<svg xmlns="http://www.w3.org/2000/svg" width="500" height="600"> <text x="2" y="18" fill="orange"> wow! I love this! </text> </svg>';
        string memory actualUri = deployer.svgToImageURI(svg);
        assert(keccak256(abi.encodePacked(actualUri)) == keccak256(abi.encodePacked(expectedUri)));
    }
}