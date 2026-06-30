ONEID


                 Customer
                     │
                     ▼
        Upload Documents (One Time)
                     │
                     ▼
              Bank A Verifies
                     │
                     ▼
      Verifiable Credential Created
                     │
                     ▼
          SHA-256 Hash Generated
                     │
                     ▼
      Ethereum Sepolia Smart Contract
                     │
                     ▼
      Credential ID + QR Code Generated
                     │
                     ▼
         Customer Wallet (React)
                     │
                     ▼
       Customer Shares QR with Bank B
                     │
                     ▼
         Bank B Verifies on Blockchain
                     │
                     ▼
            KYC Accepted Instantly


System Architecture:

                    React Frontend
                         │
               ──────────┼──────────
                         │
                   FastAPI Backend
                         │
      ┌──────────────────┼──────────────────┐
      │                  │                  │
 KYC Service      VC Service      Verification Service
      │                  │                  │
      └──────────────────┼──────────────────┘
                         │
                    PostgreSQL
                         │
                  Blockchain Service
                         │
                 Ethereum Sepolia
                         │
              CredentialRegistry.sol

Step 4: Assign Team Responsibilities

Assuming 5 members:

Member	Responsibility
You	Solution Architecture + Blockchain + Integration
Member 2	React UI
Member 3	FastAPI APIs
Member 4	Smart Contract + Web3
Member 5	Testing + PPT + Documentation

Step 5: Explain the Tech Stack
| Layer          | Technology                          |
| -------------- | ----------------------------------- |
| Frontend       | React + Vite + Tailwind + Shadcn UI |
| Backend        | FastAPI                             |
| Database       | PostgreSQL                          |
| Blockchain     | Ethereum Sepolia                    |
| Smart Contract | Solidity                            |
| Wallet         | MetaMask                            |
| Blockchain SDK | Web3.py                             |
| Authentication | JWT                                 |

Step 6: Explain Why Blockchain

Use this simple analogy:

Today, every bank verifies your identity separately. Our platform allows one trusted bank to verify your identity once and issue a digital credential. Other banks can instantly verify its authenticity on Ethereum without repeating the KYC process. Customer data remains private because only a cryptographic hash is stored on the blockchain.

Development Timeline
Day 1
Architecture
README
UI Design

Day 2
React
Backend

Day 3
Blockchain

Day 4
Integration

Day 5
Testing

Day 6
Presentation

Day 7
Demo
