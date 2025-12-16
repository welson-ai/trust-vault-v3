## CONTRACT ADDRESS
0xd23ce280FfEd6e7D77C4D40bE7eC0A2482D92A8f
sourcify: ** https://repo.sourcify.dev/534352/0xd23ce280FfEd6e7D77C4D40bE7eC0A2482D92A8f **



## OVERVIEW
Trust Vault is a secure digital wallet and escrow platform designed to make online transactions safer and more transparent. Built on the Scroll blockchain, Trust Vault helps freelancers, online shoppers, and community groups manage money with confidence by introducing trust, accountability, and clarity into digital payments.

By deploying on Scroll, Trust Vault benefits from fast, low-cost transactions and full Ethereum compatibility, while maintaining a user-friendly experience. The platform is designed to work for everyday users, including those with little or no prior blockchain experience, making decentralized finance more accessible and practical.

## PROJECT DESCRIPTION
Trust Vault addresses common trust challenges in digital payments by providing a shared vault system where funds can be safely held, managed, and released based on agreed conditions. Freelancers can receive payments securely once work is completed, shoppers can transact knowing their funds are protected until delivery, and community groups such as chamas can pool and manage funds transparently.

To support modern and automated payments, Trust Vault integrates X402, a next-generation payment protocol. While X402 operates natively on the Base network, Trust Vault uses a backend payment relay to connect Scroll-based transactions with X402. This allows the platform to benefit from X402’s secure and automated payment flow without requiring users to leave the Scroll ecosystem or deal with cross-chain complexity.

All core vault logic, escrow rules, and transaction records are handled on Scroll, ensuring transparency and reliability. The backend handles payment coordination quietly in the background, allowing users to focus on their goals rather than technical details.

By combining Scroll’s scalability and efficiency with X402’s payment innovation, Trust Vault delivers a practical, trust-first financial platform designed for real-world use cases and long-term growth

# DEPLOYEMENT
the project is live on ** https://trust-vault3-mocha.vercel.app/ **

# TECHSTACK

- Frontend: Next.js, Tailwind
- Backend: Supabase
- Blockchain: Solidity, Scroll
- Wallets: WalletConnect

## How It Works
1. Client creates an escrow with milestones
2. Funds are locked in a smart contract
3. Freelancer completes milestones
4. Client releases payment or opens dispute

## License
MIT

  ## Getting Started

```bash
git clone https://github.com/welson-ai/trust-vault-v3
cd trust-vault
npm install
npm run dev



