<div align="center">
  <img src="./public/hashguard-logo.png" alt="HashGuard Auditor Logo" width="120" />
  <h1>HashGuard Auditor</h1>
  <p><strong>Decentralized Multi-Chain On-Chain Auditor &amp; Anti-Flash USDT Verification Suite</strong></p>

  <p>
    <img src="https://img.shields.io/badge/Next.js-16-black?style=flat-square&logo=next.js" alt="Next.js 16" />
    <img src="https://img.shields.io/badge/React-19-61DAFB?style=flat-square&logo=react" alt="React 19" />
    <img src="https://img.shields.io/badge/TypeScript-5-3178C6?style=flat-square&logo=typescript" alt="TypeScript" />
    <img src="https://img.shields.io/badge/Flutter-Mobile%20App-02569B?style=flat-square&logo=flutter" alt="Flutter" />
    <img src="https://img.shields.io/badge/Multi--Chain-ETH%20%7C%20BSC%20%7C%20SOL%20%7C%20TRON-F59E0B?style=flat-square" alt="Multi-Chain" />
  </p>

  <p>
    <a href="https://github.com/LuckyTankBassi/HashGuardAuditor/releases/latest/download/HashGuard-Auditor-v1.0.2.apk">
      <img src="https://img.shields.io/badge/Download_APK-v1.0.2-3DDC84?style=for-the-badge&logo=android&logoColor=white" alt="Download Android APK" />
    </a>
    <a href="https://github.com/LuckyTankBassi/HashGuardAuditor/releases">
      <img src="https://img.shields.io/badge/GitHub_Releases-All_Versions-181717?style=for-the-badge&logo=github&logoColor=white" alt="GitHub Releases" />
    </a>
  </p>
</div>

---

## Overview

**HashGuard Auditor** is a multi-chain blockchain transaction and wallet verification platform built to detect counterfeit token contracts and protect users from **Flash USDT** and spoofed-token scams. It includes both a **Next.js web application** and a **Flutter mobile app** (`auditor_mobile/`), querying public on-chain RPC nodes directly with automatic fallback RPC support.

## Key Features

- **Real-Time Transaction Verification**: Verify transaction hashes (`txHash`) across multiple networks and inspect status, transfer type, amount, sender/recipient addresses, block number, and network fees.
- **Anti-Flash ID Shield (Official Contract Whitelisting)**: Validates token transfers against verified official USDT contract addresses to flag spoofed or counterfeit tokens.
- **Multi-Chain Wallet Balance Checker**: Query native and USDT balances for a wallet address across supported networks in parallel.
- **Automatic RPC Failover**: Configured with primary and fallback public RPC endpoints per network for resilient on-chain lookups.
- **Web + Mobile Companion**:
  - **Web App**: Next.js 16, React 19, Tailwind CSS v4, dark/light theme support (`next-themes`), and PWA manifest/service worker support.
  - **Mobile App (`auditor_mobile/`)**: Cross-platform Flutter application with PDF audit report generation and sharing (`pdf`, `share_plus`).

## Supported Networks & Official USDT Contracts

| Network | Family | Native Currency | Explorer | Official USDT Contract |
| :--- | :--- | :--- | :--- | :--- |
| **Ethereum Mainnet** | EVM | `ETH` | [etherscan.io](https://etherscan.io) | `0xdac17f958d2ee523a2206206994597c13d831ec7` |
| **BNB Smart Chain** | EVM | `BNB` | [bscscan.com](https://bscscan.com) | `0x55d398326f99059fF775485246999027B3197955` |
| **Solana Mainnet** | Solana | `SOL` | [solscan.io](https://solscan.io) | `Es9vMFrzaCERmJfrF4H2FYD4KCoNkY11McCe8BenwNYB` |
| **Tron Mainnet** | Tron | `TRX` | [tronscan.org](https://tronscan.org/#) | `TR7NHqjeKQxGTCi8q8ZY4pL8otSzgjLj6t` |

## Tech Stack

### Web Application (`/`)
- **Framework**: Next.js 16 (`App Router`), React 19, TypeScript 5
- **Styling & UI**: Tailwind CSS v4, `lucide-react`, `next-themes`
- **Blockchain SDKs**: `ethers` v6 (Ethereum & BSC), `@solana/web3.js` (Solana), `tronweb` (Tron)

### Mobile Application (`/auditor_mobile`)
- **Framework**: Flutter (Dart SDK `^3.12.2`)
- **Packages**: `http`, `crypto`, `shared_preferences`, `google_fonts`, `pdf`, `path_provider`, `share_plus`, `intl`

## Project Structure

```text
├── app/                    # Next.js App Router pages, layout, login & auth actions
├── components/             # UI components (TransactionForm, TransactionResult, BalanceResult, etc.)
├── lib/web3/               # Multi-chain network configs, balance fetcher & chain verifiers
│   └── verifiers/          # Chain-specific verifiers (evm.ts, solana.ts, tron.ts)
├── public/                 # Static assets, chain logos, PWA manifest & service worker
├── auditor_mobile/         # Flutter cross-platform mobile application
│   └── lib/                # Core, screens, services, and widgets
├── netlify.toml            # Netlify deployment configuration
└── package.json            # Web dependencies and scripts
```

## Getting Started

### 1. Web Application

```bash
# Install dependencies
npm install

# Run the development server
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) in your browser.

```bash
# Build for production
npm run build

# Start production server
npm start

# Run linter
npm run lint
```

### 2. Mobile Application (`auditor_mobile`)

```bash
cd auditor_mobile

# Install Flutter packages
flutter pub get

# Run on connected device or emulator
flutter run
```

---

<p align="center">
  Built with precision for transparent, on-chain crypto verification.
</p>
