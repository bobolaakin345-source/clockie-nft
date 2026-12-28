# Clockie NFT

An ERC721 NFT built with Foundry. Each token is minted with its own metadata link.

## TimeNft deployment

Verified on Sepolia:
https://sepolia.etherscan.io/address/0xbC5111c09AD324BbC46C703c646240b69da77308#code

## Setup

```bash
git clone --recurse-submodules https://github.com/bobolaakin345-source/clockie-nft.git
cd clockie-nft
forge build
```

## Test

```bash
forge test
```

## Deploy

```bash
forge script script/DeployTimeNft.s.sol:DeployTimeNft --rpc-url $SEPOLIA_RPC_URL --account <keystore_name> --broadcast
```

## Mint

```bash
forge script script/Interactions.s.sol:MintTimeNft --rpc-url $SEPOLIA_RPC_URL --account <keystore_name> --broadcast
```

## CloockMoodNft deployment

CloockMoodNft: [0xD122092c2243eb045BC7bAc6678f37C797Ed7a4c](https://sepolia.etherscan.io/address/0xD122092c2243eb045BC7bAc6678f37C797Ed7a4c#code) (verified)

## CloockMoodNft

A fully on-chain SVG NFT. The owner or an approved address can call `flipMood` to switch between Clockie (happy) and Anticlockie (sad).

```bash
forge script script/DeployCloockMoodNft.s.sol --rpc-url $SEPOLIA_RPC_URL --account <keystore_name> --broadcast --verify
```
