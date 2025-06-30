# 💸 CrowdFunding Smart Contract (Solidity Project)

This project is a basic **CrowdFunding decentralized application (dApp)** developed as part of a Web3 bootcamp project. It allows users to create fundraising campaigns, accept contributions from the public, and enables the campaign owner to withdraw funds once the funding goal is met.

---

## 📌 Features

- ✅ Create new crowdfunding projects with a title, description, goal, and deadline.
- ✅ Fund any active project using ETH.
- ✅ Withdraw funds once the funding goal is met (by the project owner).
- ✅ Soft-delete a project (without removing it from storage).
- ✅ View all active projects.
- ✅ Get the current balance of any project.

---

## 🛠️ Technologies Used

- **Solidity** `^0.8.0`
- **Remix IDE** for development and testing
- **Ethereum Blockchain**
- **MetaMask** for account interactions
- **Ethers.js** for frontend integration (not included in this repo but available separately)

---

## 🧱 Smart Contract Structure

### `struct Project`

Each project contains:
- `owner` (address): Creator of the project
- `title` (string): Campaign title
- `description` (string): Brief explanation of the campaign
- `goal` (uint): Target funding amount (in wei)
- `deadline` (uint): Timestamp when funding ends
- `balance` (uint): Current amount raised
- `isDeleted` (bool): Flag to disable project without deleting from blockchain

---

## 🧮 Functions Overview

| Function | Visibility | Description |
|----------|------------|-------------|
| `createProject()` | `public` | Creates a new project |
| `fundProject()` | `public payable` | Fund a specific project with ETH |
| `withdrawFunds()` | `public` | Allows the project owner to withdraw funds once goal is met |
| `deleteProject()` | `external` | Soft-delete the project (only by owner) |
| `getBalance()` | `public view` | Returns current balance of the project |
| `getAllProjects()` | `public view` | Returns a list of all active (non-deleted) projects |

---

## 🔒 Modifiers Used

- `onlyOwner(_id)` – Ensures only the project creator can call the function.
- `notDeleted(_id)` – Ensures the project is still active and not soft-deleted.

---

## 🚀 How to Test in Remix IDE

1. Visit [Remix IDE](https://remix.ethereum.org/)
2. Paste the contract code into a new `.sol` file.
3. Compile using **Solidity Compiler** (select version `0.8.x`).
4. Deploy the contract using **Injected Provider** (e.g., MetaMask).
5. Interact with functions such as `createProject`, `fundProject`, etc.

---

## 🔗 Project Flow Example

1. `createProject(...)` → User creates a campaign with a goal of 1 ETH and 10-day duration.
2. Others call `fundProject(id)` and send ETH.
3. Once the goal is met, the project owner calls `withdrawFunds(id)`.
4. If the project is no longer needed, the owner can call `deleteProject(id)`.

---

## 📦 Suggested Improvements (for future development)

- Add refund functionality if goal is not met by deadline.
- Enable milestones or partial fund withdrawals.
- Build a React or HTML/JS frontend that connects using **Ethers.js**.
- Add on-chain verification for project authenticity or allow backers to vote.

---

## 👤 Author

- **Name:** ADAMS SOLOMON
- **Bootcamp:** FITECH WEB3 BOOTCAMP
- **Year:** 2025
- **GitHub:** @solex247

---

## 📄 License

This project is licensed under the MIT License.
