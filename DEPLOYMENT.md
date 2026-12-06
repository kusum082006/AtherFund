# AetherFund – Smart Contract Deployment

## 1. Deployment Overview

AetherFund is a decentralized crowdfunding platform deployed on the Ethereum Sepolia Testnet.

The smart contract is developed using Solidity and deployed using Remix IDE. The frontend interacts with the deployed contract using Ethers.js and MetaMask.

## 2. Blockchain Network Details

| Parameter | Value |
|---|---|
| Blockchain | Ethereum |
| Network | Sepolia Testnet |
| Chain ID | 11155111 |
| Chain ID (Hexadecimal) | 0xaa36a7 |
| Currency | Sepolia ETH |
| Development Environment | Remix IDE |

## 3. Smart Contract Details

| Parameter | Value |
|---|---|
| Contract Name | AetherFund |
| Contract Address | 0x30e81bee1bfc691ec12d80eac1f53cc240f557d9 |
| Programming Language | Solidity |
| Deployment Network | Sepolia Testnet |

### Contract Address

`0x30e81bee1bfc691ec12d80eac1f53cc240f557d9`

### Block Explorer

View the deployed smart contract on Sepolia Etherscan:

https://sepolia.etherscan.io/address/0x30e81bee1bfc691ec12d80eac1f53cc240f557d9

## 4. Smart Contract Functionalities

The deployed AetherFund smart contract supports the following operations:

- `createCampaign()` – Creates a new crowdfunding campaign.
- `contribute()` – Allows users to contribute ETH to a campaign.
- `campaignCount()` – Returns the total number of campaigns created.
- `campaigns()` – Retrieves campaign information.
- `getCampaignDetails()` – Retrieves detailed campaign information.
- `getBalance()` – Retrieves the smart contract's ETH balance.
- `withdrawFunds()` – Allows eligible campaign creators to withdraw funds.
- `claimRefund()` – Allows eligible contributors to claim refunds.

## 5. Frontend Integration

The frontend connects to the deployed smart contract using Ethers.js.

The application uses:

- MetaMask for wallet connectivity.
- Sepolia Testnet for blockchain transactions.
- Ethers.js for smart contract interaction.
- The deployed contract address to identify the smart contract.

## 6. Deployment and Testing Requirements

To interact with the application:

1. Install the MetaMask browser extension.
2. Select the Sepolia Testnet.
3. Ensure the wallet has sufficient Sepolia ETH.
4. Open the AetherFund frontend.
5. Connect the MetaMask wallet.
6. Create a campaign or contribute to an existing campaign.
7. Approve transactions through MetaMask.
8. Verify transactions using Sepolia Etherscan.

## 7. Important Notes

- This deployment is on the Sepolia Testnet, not Ethereum Mainnet.
- Sepolia ETH is test cryptocurrency and has no real monetary value.
- Every blockchain transaction requires gas fees paid in Sepolia ETH.
- The contract address is publicly accessible through the blockchain explorer.
- Never share wallet recovery phrases or private keys.

## 8. Deployment Tools

| Tool | Purpose |
|---|---|
| Remix IDE | Smart contract development and deployment |
| MetaMask | Wallet connection and transaction approval |
| Sepolia Etherscan | Contract and transaction verification |
| Ethers.js | Frontend and blockchain integration |
| Visual Studio Code | Frontend development |

---

**Project:** AetherFund

**Deployment Status:** Deployed on Ethereum Sepolia Testnet

**Contract Address:** 0x30e81bee1bfc691ec12d80eac1f53cc240f557d9
