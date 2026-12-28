// SPDX-License-Identifier: MIT
pragma solidity ^0.8.33;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";


contract CloockMoodNft is ERC721 {
    error CloockMoodNft__CantFlipMoodIfNotOwner();

    uint256 private s_tokenCounter;
    string private s_anticlockieSvgImageUri;
    string private s_clockieSvgImageUri;

    enum Mood {
        CLOCKIE,
        ANTICLOCKIE
    }

    mapping(uint256 => Mood) private s_tokenIdToMood;

    constructor(
        string memory anticlockieSvgImageUri,
        string memory clockieSvgImageUri
        ) ERC721("CloockMood Nft", "CMN") {
            s_tokenCounter = 0;
            s_anticlockieSvgImageUri = anticlockieSvgImageUri;
            s_clockieSvgImageUri = clockieSvgImageUri;
        }

        function mintNft() public {
            _safeMint(msg.sender, s_tokenCounter);
            s_tokenIdToMood[s_tokenCounter] = Mood.CLOCKIE;
            s_tokenCounter++;
        }

        function flipMood(uint256 tokenId) public {
           if (!_isAuthorized(ownerOf(tokenId), msg.sender, tokenId)) {
            revert  CloockMoodNft__CantFlipMoodIfNotOwner();
           }
           if (s_tokenIdToMood[tokenId] == Mood.CLOCKIE) {
            s_tokenIdToMood[tokenId] = Mood.ANTICLOCKIE;
           } else {
                 s_tokenIdToMood[tokenId] = Mood.CLOCKIE;
           }
        }

        function _baseURI() internal pure override returns (string memory) {
            return "data:application/json;base64,";
        }

        function tokenURI(uint256 tokenId) public view override returns (string memory) {
            string memory imageURI;
            if(s_tokenIdToMood[tokenId] == Mood.CLOCKIE) {
                imageURI = s_clockieSvgImageUri;
            } else {
                imageURI = s_anticlockieSvgImageUri;
            }
return
    string(
        abi.encodePacked(
            _baseURI(), Base64.encode(
            bytes(
                abi.encodePacked(
                    '{"name": "', name(), '", "description": "An NFT that tells the time when one is happy and sad.", "attributes": [{"trait_type": "moodiness", "value": 100}], "image": "',
                    imageURI, 
                    '"}'
                )
            )
                )
            )
                    );
        }
}