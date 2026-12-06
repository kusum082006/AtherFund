# AetherFund – Decentralized Crowdfunding Platform

## 📌 About the Project

AetherFund is a blockchain-based decentralized crowdfunding platform that allows individuals to create fundraising campaigns and receive contributions from supporters using cryptocurrency.

The platform uses Ethereum smart contracts to ensure transparency, security, and reliability in crowdfunding transactions. Users can connect their MetaMask wallets, create campaigns, contribute ETH, track fundraising progress, and interact directly with the blockchain.

## 🎯 Project Objectives

- To develop a decentralized crowdfunding platform.
- To provide transparent and secure fundraising using blockchain technology.
- To eliminate the need for centralized crowdfunding intermediaries.
- To enable users to create and support fundraising campaigns.
- To maintain transparent records of transactions on the blockchain.

## ✨ Features

- **Wallet Integration:** Connect MetaMask wallets to the platform.
- **Create Campaigns:** Create fundraising campaigns with a target amount and deadline.
- **Contribute ETH:** Support campaigns using Sepolia ETH.
- **Campaign Tracking:** View campaign goals, total contributions, and progress.
- **Smart Contract Integration:** Execute crowdfunding operations through Solidity smart contracts.
- **Withdraw Funds:** Allow campaign creators to withdraw funds according to smart contract conditions.
- **Refund Mechanism:** Allow eligible contributors to claim refunds.
- **On-Chain Activity:** Track blockchain transactions and campaign activities.
- **Multiple Wallet Support:** Different MetaMask accounts can independently contribute to campaigns.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| HTML | Frontend structure |
| CSS | Website styling |
| JavaScript | Frontend functionality |
| Solidity | Smart contract development |
| Ethereum | Blockchain platform |
| Ethers.js | Blockchain interaction |
| MetaMask | Wallet connection |
| Remix IDE | Smart contract development and deployment |
| Sepolia | Ethereum test network |

## 📂 Project Structure

```text
AetherFund/
│
├── AetherFund_Sepolia_Live.html
├── crowdfunding.sol
├── README.md
└── DEPLOYMENT.md
```

## ⛓️ Blockchain Deployment Details

| Parameter | Details |
|---|---|
| Blockchain | Ethereum |
| Network | Sepolia Testnet |
| Chain ID | 11155111 |
| Cryptocurrency | Sepolia ETH |
| Smart Contract Address | 0x30e81bee1bfc691ec12d80eac1f53cc240f557d9 |
| Development Tool | Remix IDE |

### Smart Contract

The AetherFund smart contract is deployed on the Ethereum Sepolia Testnet.

**Contract Address:**

`0x30e81bee1bfc691ec12d80eac1f53cc240f557d9`

**View Contract on Etherscan:**

https://sepolia.etherscan.io/address/0x30e81bee1bfc691ec12d80eac1f53cc240f557d9

## 🚀 How to Run the Project Locally

### Prerequisites

- Google Chrome browser
- MetaMask browser extension
- Python installed on your system
- Sepolia ETH for testing transactions

### Steps

**1. Clone the repository**

```bash
git clone https://github.com/kusum082006/AtherFund
```

**2. Open the project folder**

Open the downloaded AetherFund folder in Visual Studio Code.

**3. Configure MetaMask**

- Install the MetaMask browser extension.
- Open MetaMask.
- Switch to the Sepolia test network.
- Make sure your wallet has Sepolia ETH.

**4. Start the local server**

Open the VS Code terminal inside the project folder and execute:

```bash
python -m http.server 5500
```

**5. Open the application**

Open Google Chrome and visit:

```text
http://localhost:5500/AetherFund_Sepolia_Live.html
```

**6. Connect your wallet**

Click the Connect Wallet button and connect your MetaMask account.

You can now create campaigns and contribute to existing campaigns using Sepolia ETH.

## 🔐 Security and Network Information

- The application interacts with a deployed smart contract on the Sepolia Testnet.
- Transactions require MetaMask wallet approval.
- Contributions use test ETH and do not represent real monetary investments.
- Never share your MetaMask recovery phrase or private keys.

## 🔮 Future Enhancements

- Deploy the application on Ethereum Mainnet.
- Add IPFS integration for decentralized campaign images and documents.
- Introduce user profiles and campaign categories.
- Improve campaign analytics and reporting.
- Add enhanced wallet and transaction history features.
- Develop a responsive mobile-friendly interface.

## 👩‍💻 Project Information

**Project Name:** AetherFund

**Project Type:** Blockchain-Based Decentralized Crowdfunding Platform

**Domain:** Blockchain Technology and Web3

**Development Tools:** Visual Studio Code, Remix IDE, MetaMask

---

* AetherFund – Empowering transparent and decentralized fundraising through blockchain technology.*
