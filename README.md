# MediTrack
### Blockchain-Based Medicine Traceability and Anti-Counterfeit System

MediTrack is a blockchain-based medicine traceability system designed to help verify the authenticity of medicines and prevent counterfeit drugs from entering the pharmaceutical supply chain.

The application uses an Ethereum smart contract to record medicine batches, track their movement through the supply chain, and allow users to verify medicine information using a unique Batch ID or QR code.

## Problem Statement

Counterfeit medicines are a serious concern in the pharmaceutical industry. Traditional medicine tracking systems may lack transparency and make it difficult to verify the authenticity and movement of medicines.

MediTrack addresses this problem by using blockchain technology to provide transparent and verifiable medicine batch records.

## Objectives

- To provide a system for registering medicine batches.
- To track medicines across different supply-chain stages.
- To verify medicine authenticity using a unique Batch ID.
- To identify recalled and unregistered medicines.
- To provide QR-code-based medicine verification.
- To maintain transparent records using blockchain technology.

## Features

- **Medicine Registration:** Register new medicine batches with medicine name, Batch ID and validity period.
- **Medicine Verification:** Check whether a medicine batch is genuine, recalled, expired or not found.
- **Supply Chain Tracking:** Track the movement of medicines through Manufactured, Distributor, Pharmacy and Sold stages.
- **Medicine Recall:** Allow the authorized regulator/admin to recall a medicine batch.
- **QR Code Generation:** Generate a unique QR code for each registered medicine batch.
- **QR Code Download:** Download the generated QR code as a PNG image.
- **Blockchain Records:** Store medicine batch information and updates through an Ethereum smart contract.

## System Architecture

The system consists of the following components:

1. **User Interface:** HTML, CSS and JavaScript provide the web interface.
2. **Ethers.js:** Connects the frontend application with the Ethereum blockchain.
3. **MetaMask:** Used to connect the user's wallet and approve blockchain transactions.
4. **Sepolia Testnet:** Ethereum test network used for deploying and interacting with the smart contract.
5. **Solidity Smart Contract:** Handles medicine registration, verification, supply-chain updates and recall operations.
6. **QR Code:** Provides quick access to medicine verification through the public website.

### Architecture Flow

User → MediTrack Web Application → Ethers.js → MetaMask / Sepolia RPC → Solidity Smart Contract → Blockchain Records

## Technology Stack

| Technology | Purpose |
|---|---|
| HTML | Web page structure |
| CSS | User interface styling |
| JavaScript | Frontend functionality |
| Solidity | Smart contract development |
| Ethereum | Blockchain platform |
| Sepolia | Ethereum test network |
| Ethers.js 6.13.4 | Blockchain interaction |
| MetaMask | Wallet connection |
| QRCode.js | QR code generation |
| Remix IDE | Smart contract development and deployment |
| GitHub | Source code hosting |
| Vercel | Website deployment |

## Smart Contract Details

- **Contract Name:** MedicineTrace
- **Blockchain Network:** Ethereum Sepolia Testnet
- **Contract Address:** `0x694320a230aBCB4337A100f10176EAB5311C2980`
- **Solidity Version:** 0.8.34

### Main Smart Contract Operations

- Register medicine batches.
- Retrieve medicine batch details.
- Verify medicine status.
- Update supply-chain stages.
- Recall medicine batches.
- Apply authorization rules to blockchain operations.

## Working Methodology

1. The manufacturer registers a medicine batch using its unique Batch ID and medicine details.
2. The smart contract records the batch information on the Sepolia blockchain.
3. Authorized participants update the medicine's supply-chain stage.
4. Users enter the Batch ID or scan its QR code to verify the medicine.
5. The smart contract provides the recorded medicine information and current status.
6. If a batch is recalled, the verification interface displays a recall warning.
7. If a Batch ID is not registered, the system displays a Not Found result.

## Verification Results

The application was tested using the following sample medicine batches:

| Batch ID | Medicine | Result |
|---|---|---|
| S001 | Paracetamol 500mg | Recalled |
| S002 | Paracetamol 500mg | Genuine |
| S003 | Amoxicillin 500mg | Recalled |
| S004 | Cetirizine 10mg | Genuine |
| FAKE123 | Not Registered | Not Found |

## Live Application

**Website:** https://meditrack-eta-lovat.vercel.app

**GitHub Repository:** https://github.com/amanmk2707-oss/MediTrack

**Sepolia Contract:** https://sepolia.etherscan.io/address/0x694320a230aBCB4337A100f10176EAB5311C2980

## Installation and Execution

### Prerequisites

- A web browser.
- MetaMask browser extension.
- Sepolia test ETH for blockchain write transactions.
- Python installed (for running a local web server).

### Steps to Run Locally

1. Clone or download this repository.
2. Open the project folder.
3. Open a terminal inside the project folder.
4. Run the following command:

```bash
python -m http.server 8000
```

5. Open your browser and visit:

```text
http://localhost:8000
```

6. Connect MetaMask and select the Sepolia test network.
7. Use the application to register, track and verify medicine batches.

## Limitations

- The application currently operates on the Ethereum Sepolia test network, not Ethereum Mainnet.
- Sepolia test ETH is required for blockchain write transactions.
- The project is a prototype intended for academic demonstration.
- Medicine information depends on the accuracy of the data entered by authorized participants.

## Future Enhancements

- Integration with real pharmaceutical supply-chain systems.
- Improved analytics and reporting.
- Enhanced transaction history interface.
- Mobile application support.
- Integration with additional verification systems.

## Conclusion

MediTrack demonstrates how blockchain technology can improve transparency and traceability in the pharmaceutical supply chain. By combining smart contracts, medicine verification and QR codes, the application provides a prototype solution for identifying counterfeit, recalled and unregistered medicine batches.

---

**Project:** MediTrack  
**Category:** Blockchain Technology  
**Blockchain Network:** Ethereum Sepolia Testnet
