// SPDX-License-Identifier: MIT
pragma solidity ^0.8.33;

import {Script, console} from "forge-std/Script.sol";
import {CloockMoodNft} from "../src/CloockMoodNft.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";

contract DeployCloockMoodNft is Script {
    function run() external returns (CloockMoodNft) {
        string memory anticlockieSvg = vm.readFile("./img/anticlockie.svg");
        string memory clockieSvg = vm.readFile("./img/clockie.svg");

        vm.startBroadcast();
        CloockMoodNft cloockmoodNft = new CloockMoodNft(
            svgToImageURI(anticlockieSvg),
            svgToImageURI(clockieSvg)
        );
            vm.stopBroadcast();
            return cloockmoodNft;
    }

    function svgToImageURI(string memory svg) public pure returns(string memory) {
        string memory baseURL = "data:image/svg+xml;base64,";
        string memory svgBase64Encoded = Base64.encode(bytes(string(abi.encodePacked(svg))));
        return string(abi.encodePacked(baseURL, svgBase64Encoded));
    }
}