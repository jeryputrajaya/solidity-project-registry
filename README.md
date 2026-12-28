# Project Registry — Solidity

A simple smart contract that stores portfolio projects on-chain.
Only the contract owner can add projects, and anyone can read them.

Built as my first Solidity portfolio project while learning blockchain
development and smart contract security.

## What it does

- `addProject(title, url)` — owner adds a project (title + public link)
- `getProject(index)` — read one project by index
- `projectCount()` — total number of registered projects
- `transferOwnership(newOwner)` — hand ownership to another address

## Security basics included

- Access control with an `onlyOwner` modifier
- Input validation (empty title/URL is rejected)
- Zero-address check on ownership transfer
- Events (`ProjectAdded`, `OwnershipTransferred`) for transparency

## How to try it

1. Open [Remix IDE](https://remix.ethereum.org)
2. Create a new file `ProjectRegistry.sol` and paste the contract code
3. Compile with Solidity `0.8.20` or newer
4. Deploy on the Remix VM (no real funds needed)
5. Call `addProject`, then read it back with `getProject(0)`

## Deployed

- **BNB Smart Chain Mainnet:** [`0xeB18D7410c9627a2C1190572863B47d301c7f9b2`](https://bscscan.com/address/0xeB18D7410c9627a2C1190572863B47d301c7f9b2) — source code verified on BscScan

## Network

- Deployed on **BNB Smart Chain** for its low gas fees
- Polygon deployment planned next

## Tech

- Solidity `^0.8.20`
- Remix IDE for compiling and testing

## Author

Jery Putra Jaya — Informatics Engineering student, Universitas Bengkulu.
Interested in blockchain and cybersecurity.
