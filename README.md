# 🌴 Kampung-ZK: Privacy-Preserving Web3 Village

A grassroots Web3 initiative bringing zero-knowledge privacy to local communities. Built with [Noir](https://noir-lang.org/) for the [Aztec Network](https://aztec.network/). 

## 📖 The Vision
"Kampung" means village in Indonesian. The goal of this project is to create local economic opportunities for young people through technology, integrating agriculture management and community information kiosks. 

However, scaling Web3 to the grassroots level requires absolute privacy for the residents. **Kampung-ZK** ensures that villagers can verify their identity, age, and community rights without ever exposing their sensitive personal data (like birth dates or ID numbers) on a public blockchain.

## 🛠️ Current Circuit: Resident Identity Verification
This Noir circuit proves that a user:
1. Meets the public age requirement (e.g., 18+ for specific community grants/voting).
2. Holds a valid Resident PIN.
*All while keeping the actual age and PIN completely private.*

### Tech Stack
- **Language:** Noir
- **Environment:** Built natively on a Chromebook Linux (Debian) environment using TDD (Test-Driven Development) to optimize compute resources.

## 🚀 Quick Start (Testing)
Since this project uses the latest Barretenberg architecture, we utilize `nargo test` to validate the circuit logic locally.

```bash
# Clone the repository
git clone [https://github.com/YOUR_USERNAME/kampung_zk.git](https://github.com/YOUR_USERNAME/kampung_zk.git)
cd kampung_zk

# Run the zero-knowledge circuit tests
nargo test
