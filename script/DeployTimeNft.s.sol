// SPDX-License-Identifier: MIT
pragma solidity ^0.8.33;

import {Script} from "forge-std/Script.sol";
import {TimeNft} from "../src/TimeNft.sol";

contract DeployTimeNft is Script {
    function run() external returns (TimeNft) {
        vm.startBroadcast();
        TimeNft timeNft = new TimeNft();
        vm.stopBroadcast();
        return timeNft;
    }
}