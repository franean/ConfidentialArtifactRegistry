# Confidential Artifact Registry 🔐

**Encrypted artifact management system powered by Fully Homomorphic Encryption (FHE)**

A decentralized registry built on Zama's FHEVM where artifacts are stored with encrypted content and role-based access control. Only authorized users can edit artifacts based on encrypted role matching, ensuring complete privacy of sensitive data on-chain.

## 🎯 Project Idea

Confidential Artifact Registry revolutionizes data management by leveraging Fully Homomorphic Encryption (FHE) to create a secure, privacy-preserving registry system.

**The Problem:**
Traditional blockchain storage exposes all data publicly, making it unsuitable for confidential information like documents, credentials, or sensitive records.

**Our Solution:**
Using ZAMA's FHEVM, we enable:
- ✅ **Encrypted Storage**: Artifact content remains encrypted on-chain forever
- ✅ **Private Role Checks**: Edit permissions verified through FHE equality without revealing roles
- ✅ **Selective Decryption**: Only authorized users can decrypt specific artifacts
- ✅ **Zero Knowledge**: Contract enforces rules without seeing actual data

**How it works:**
1. **Owner** registers artifacts with encrypted content and edit-role
2. **Users** submit encrypted role values to edit artifacts
3. **Smart contract** verifies role equality using FHE (without decryption)
4. **Authorized users** can decrypt content via EIP-712 private decryption

**Use Cases:**
- 🏥 Medical records with role-based access
- 📜 Legal documents with confidential content
- 🎓 Educational credentials with private verification
- 🔑 Identity management with encrypted attributes
- 📊 Corporate data with department-level access control

## 📍 Contract Address

**Sepolia Testnet:**
```
0xfBD0140eB106f6bc005905fe4D7699494805528F
```

🔍 **View on Etherscan:** [https://sepolia.etherscan.io/address/0xfBD0140eB106f6bc005905fe4D7699494805528F](https://sepolia.etherscan.io/address/0xfBD0140eB106f6bc005905fe4D7699494805528F)

## 📋 Prerequisites

- **Node.js** v20+
- **npm** v7.0.0+
- **MetaMask** or any Web3 wallet
- **Sepolia ETH** (get from [faucet](https://sepoliafaucet.com/))

## 🚀 Installation

```bash
# Clone the repository
git clone https://github.com/OlehK25/confidential-artifact-registry.git
cd confidential-artifact-registry

# Install dependencies
npm install

# Set up environment variables (for deployment)
npx hardhat vars set MNEMONIC          # Your 12-word seed phrase
npx hardhat vars set PRIVATE_KEY       # Your MetaMask Private Key
npx hardhat vars set INFURA_API_KEY    # For Sepolia network access
```

## 🏗️ How to Launch

### Backend (Smart Contract)

#### 1. Compile the Contract

```bash
npx hardhat compile
```

Expected output:
```
Compiled 1 Solidity file successfully (evm target: paris).
```

#### 2. Run Tests (Optional)

```bash
npm run test
```

#### 3. Deploy to Sepolia Testnet

```bash
npx hardhat deploy --network sepolia
```

Expected output:
```
Deploying ConfidentialArtifactRegistry...
Deployed at: 0xfBD0140eB106f6bc005905fe4D7699494805528F
```

⚠️ **Important:** After deployment, update the contract address in `frontend/public/index.html` (line 801)

### Frontend (Web UI)

The frontend is a single-page application with a holographic terminal design inspired by Matrix/Tron aesthetics.

#### Method 1: Using Python

```bash
# Navigate to frontend directory
cd frontend/public

# Start local server
python3 -m http.server 8080

# Open browser
# http://localhost:8080
```

#### Method 2: Using Node.js http-server

```bash
# Install http-server globally (first time only)
npm install -g http-server

# Serve frontend
npx http-server frontend/public -p 8080

# Open browser
# http://localhost:8080
```

#### Method 3: Direct File Access

Simply open `frontend/public/index.html` directly in your browser (Chrome, Firefox, Edge).

## 🔨 How to Deploy the Contract

### Quick Deployment Guide

```bash
# 1. Clean previous builds
npx hardhat clean

# 2. Compile contracts
npx hardhat compile

# 3. Deploy to Sepolia
npx hardhat deploy --network sepolia

# 4. Copy the deployed address from output
# Example: "Deployed at: 0xfBD0140eB106f6bc005905fe4D7699494805528F"

# 5. Update frontend config
# Edit frontend/public/index.html
# Find line 801: CONTRACT_ADDRESS: "0xfBD0140eB106f6bc005905fe4D7699494805528F"
# Replace with your new address
```

### Verify Contract on Etherscan (Optional)

```bash
npx hardhat verify --network sepolia 0xfBD0140eB106f6bc005905fe4D7699494805528F
```

## 💡 Example Commands & Usage

### 👑 As an Owner (Register Artifact)

**Via Web UI:**

1. **Connect Wallet**
   - Click "CONNECT WALLET"
   - Approve MetaMask connection
   - Ensure you're on Sepolia network

2. **Register New Artifact**
   - Navigate to "REGISTER ARTIFACT" tab
   - Enter artifact details:
     - Artifact ID: `1`
     - Content Value: `12345` (any uint256)
     - Edit Role: `42` (secret role number)
   - Click "▶ ENCRYPT"
   - Wait for encrypted handles to appear

3. **Submit to Blockchain**
   - Click "▶ SEND TX"
   - Confirm transaction in MetaMask
   - Wait for confirmation in terminal log

**Example Flow:**
```
Step 1: ENCRYPT
├── Artifact ID: 1
├── Content: 12345
└── Role: 42

Step 2: SEND TX
├── Content Handle: 0x3e5f7a9b2c4d8e1f...
├── Role Handle: 0x8d4c2a1f9e7b5d3c...
├── Proof: 0x9a7b5c3d1e2f4a6b...
└── Tx: 0x7f4e2c9a1b3d5f8e...

Step 3: CONFIRM
└── ✅ Artifact #1 registered in block 5234567
```

### ⚡ As a User (Edit Artifact)

**Via Web UI:**

1. **Connect Wallet**
   - Connect with MetaMask

2. **Edit Artifact**
   - Navigate to "EDIT ARTIFACT" tab
   - Enter editing details:
     - Artifact ID: `1`
     - Your Role: `42` (must match registered role)
     - New Content: `99999`
   - Click "▶ ENCRYPT"

3. **Submit Edit Transaction**
   - Click "▶ SEND TX"
   - Confirm transaction in MetaMask
   - If role matches, content will be updated (encrypted)

**Example Flow:**
```
Step 1: ENCRYPT
├── Artifact ID: 1
├── Caller Role: 42 (matching)
└── New Content: 99999

Step 2: SEND TX
├── Role Handle: 0x2d8f4a6c9e1b3f7d...
├── Content Handle: 0x5b3a7c9f2e4d6a1b...
└── Tx: 0x4f8e2a9c1d3b5f7e...

Step 3: RESULT
└── ✅ Edit submitted! (Content updated if role matched)
```

### 🔍 As Anyone (View & Decrypt)

**Via Web UI:**

1. **Fetch Encrypted Handle**
   - Navigate to "VIEW & DECRYPT" tab
   - Enter Artifact ID: `1`
   - Click "▶ FETCH HANDLE"

2. **Decrypt Content (Private)**
   - Click "▶ DECRYPT (EIP-712)"
   - Sign EIP-712 message in MetaMask
   - View decrypted content (only you can see it)

3. **Grant Access (Owner Only)**
   - Enter address to grant access
   - Click "▶ GRANT ACCESS"
   - That address can now decrypt the artifact

**Example Flow:**
```
Step 1: FETCH HANDLE
├── Artifact ID: 1
└── Content Handle: 0x7c4e2a9b3d1f5e8a...

Step 2: DECRYPT (EIP-712)
├── Generate keypair
├── Sign EIP-712 message
├── Request decryption
└── 🔓 Decrypted Content: 99999

Step 3: GRANT ACCESS (Optional)
├── Grant to: 0x742d35Cc6634C0532925a3b844Bc9e7595f0bEb
└── ✅ Access granted!
```

## 📊 Contract Functions

### 👑 Owner Functions

| Function | Description | Parameters |
|----------|-------------|------------|
| `registerArtifact(uint256, externalEuint256, externalEuint256, bytes)` | Register new artifact with encrypted content & role | `artifactId`, `externalContent`, `externalEditRole`, `proof` |
| `updateArtifactRole(uint256, externalEuint256, bytes)` | Update encrypted edit-role for artifact | `artifactId`, `externalNewRole`, `proof` |
| `publishContent(uint256)` | Make artifact content publicly decryptable | `artifactId` |
| `grantAccessToContent(uint256, address)` | Grant decryption permission | `artifactId`, `to` |

### 👤 User Functions (Anyone)

| Function | Description | Parameters |
|----------|-------------|------------|
| `editArtifact(uint256, externalEuint256, externalEuint256, bytes)` | Edit artifact (if role matches) | `artifactId`, `externalCallerRole`, `externalNewContent`, `proof` |
| `getContentHandle(uint256)` | Get encrypted content handle | `artifactId` |

### 📖 View Functions

| Function | Description | Returns |
|----------|-------------|---------|
| `owner()` | Get contract owner address | `address` |
| `getContentHandle(uint256)` | Get encrypted content handle | `bytes32` |
| `getEditRoleHandle(uint256)` | Get encrypted role handle (owner only) | `bytes32` |

## 🎨 UI Design

The frontend features a **unique holographic terminal design** inspired by cyberpunk aesthetics:

### Design Highlights:
- 🌈 **Neon Color Scheme**: Green (#00ff41), Orange (#ff6b1a), Cyan (#00d9ff)
- 📺 **Scanline Effect**: Animated CRT monitor simulation
- 🔷 **Geometric Patterns**: Grid and hexagonal overlays
- ⚡ **Glow Animations**: Pulsing neon effects
- 🔻 **Clip-path Styling**: Angular, futuristic shapes
- 🖥️ **Terminal Logging**: Real-time activity monitor

### UI Screenshots

#### Main Interface — Register Artifact
*Owner encrypts and registers artifacts with encrypted content and roles*

<img width="1920" height="919" alt="image" src="https://github.com/user-attachments/assets/957116bc-a6b5-4a59-a8a4-84b174bfe58b" />

#### Edit Flow — Role-Based Access
*Users encrypt their role and edit artifacts if permission matches*

<img width="1920" height="919" alt="image" src="https://github.com/user-attachments/assets/668ac5b2-71af-4670-a86a-53779f9eb004" />

#### Decrypt Flow — Private Viewing
*Authorized users decrypt content via EIP-712 signature*

<img width="1920" height="919" alt="image" src="https://github.com/user-attachments/assets/6cdf8ec0-7aa5-4af0-8724-6b098dc714d7" />

## 🛠️ Technology Stack

| Component | Technology |
|-----------|-----------|
| **Smart Contracts** | Solidity 0.8.24+ |
| **FHE Framework** | Zama FHEVM |
| **Development** | Hardhat, TypeScript |
| **Frontend** | Vanilla JavaScript, Ethers.js v6 |
| **Encryption** | Zama Relayer SDK v0.2.0 |
| **Network** | Ethereum Sepolia Testnet |
| **Styling** | Custom CSS (Cyberpunk/Holographic) |
| **Fonts** | Orbitron, Share Tech Mono |

## 🏗️ Project Structure

```
confidential-artifact-registry/
├── contracts/
│   └── ConfidentialArtifactRegistry.sol  # Main FHE artifact registry
├── deploy/
│   └── 00_deploy.ts                       # Deployment script
├── frontend/
│   └── public/
│       └── index.html                     # Holographic terminal dApp
├── test/
│   └── ConfidentialArtifactRegistry.test.ts  # Contract tests
├── hardhat.config.ts                      # Hardhat configuration
├── package.json                           # Dependencies
└── README.md                              # This file
```

## 🔐 Security Considerations

- ✅ **FHE Operations**: All comparisons happen homomorphically without decryption
- ✅ **Access Control**: Owner-only functions protected by `onlyOwner` modifier
- ✅ **Role Verification**: FHE equality check ensures privacy-preserving access control
- ✅ **EIP-712 Signatures**: Secure user decryption with typed data signing
- ✅ **ACL Management**: Proper permission handling via `FHE.allow()` and `FHE.allowThis()`
- ✅ **Content Privacy**: `FHE.select()` ensures old content remains if role doesn't match

## 🧪 Testing

Run the test suite:

```bash
npm run test
```

Expected output:
```
  ConfidentialArtifactRegistry
    ✓ Should deploy successfully
    ✓ Owner can register artifact
    ✓ User can edit artifact with correct role
    ✓ User cannot edit with wrong role
    ✓ Can fetch content handle
    ✓ Owner can grant access
    ✓ EIP-712 user decrypt works
```

## 📚 Resources

- **FHEVM Documentation**: [https://docs.zama.ai/fhevm](https://docs.zama.ai/fhevm)
- **Zama Protocol Guides**: [https://docs.zama.ai/protocol](https://docs.zama.ai/protocol)
- **Relayer SDK Docs**: [https://docs.zama.ai/protocol/solidity-guides/development-guide/relayer-sdk](https://docs.zama.ai/protocol/solidity-guides/development-guide/relayer-sdk)
- **Hardhat Documentation**: [https://hardhat.org/getting-started/](https://hardhat.org/getting-started/)
- **Sepolia Faucet**: [https://sepoliafaucet.com/](https://sepoliafaucet.com/)
- **Ethers.js v6 Docs**: [https://docs.ethers.org/v6/](https://docs.ethers.org/v6/)
- **FHE ACL Guide**: [https://docs.zama.ai/fhevm/guides/acl](https://docs.zama.ai/fhevm/guides/acl)

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

BSD-3-Clause-Clear License

---

**Built with ❤️ using Zama FHEVM — Privacy-Preserving Artifact Management on Ethereum**

🔒 **Private** • ⚡ **Encrypted** • 🌐 **Decentralized** • 🔐 **Secure**

---

### Quick Start Summary

```bash
# 1. Install dependencies
npm install

# 2. Deploy contract
npx hardhat deploy --network sepolia

# 3. Start frontend
cd frontend/public && python3 -m http.server 8080

# 4. Open browser
# http://localhost:8080

# 5. Connect wallet and start managing encrypted artifacts! 🚀
```

### Contact & Support

- **GitHub**: [OlehK25/confidential-artifact-registry](https://github.com/OlehK25/confidential-artifact-registry)
- **Issues**: [Report bugs or request features](https://github.com/OlehK25/confidential-artifact-registry/issues)
- **Zama Community**: [https://community.zama.ai/](https://community.zama.ai/)

---

*Made with Zama FHEVM for truly private smart contracts* 🛡️✨