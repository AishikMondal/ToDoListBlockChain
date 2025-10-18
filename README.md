# ✅ On-Chain To-Do List DApp (Smart Contract Project)

A simple decentralized **To-Do List Application** built using **Solidity** and deployed on the **Flow EVM Testnet**.  
This project allows users to **add, view, toggle, and delete tasks** — all stored **on-chain** permanently, representing the basics of blockchain-based data handling and smart contract interaction.

---

## 🚀 Project Overview

This project demonstrates how to:
- Build and deploy a **basic smart contract** using Solidity.
- Understand **state variables**, **mappings**, **structs**, and **events**.
- Interact with your contract using **Remix IDE** and **MetaMask**.
- Store and manage a simple list of user-specific tasks on-chain.

---

## 🧠 Smart Contract Details

### **Contract Name:** `ToDoList`
### **Network:** Flow EVM Testnet (Chain ID: 545)
### **Contract Address:** `0x1cD3Ad2832915c79FACAF5BE0c0D4e03C27b282f`

---

## 🧩 Solidity Code

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ToDoList {
    struct Task {
        uint id;
        string content;
        bool completed;
    }

    mapping(address => Task[]) private userTasks;

    event TaskCreated(address user, uint taskId, string content);
    event TaskToggled(address user, uint taskId, bool completed);
    event TaskDeleted(address user, uint taskId);

    function addTask(string calldata _content) external {
        uint taskId = userTasks[msg.sender].length;
        userTasks[msg.sender].push(Task(taskId, _content, false));
        emit TaskCreated(msg.sender, taskId, _content);
    }

    function getMyTasks() external view returns (Task[] memory) {
        return userTasks[msg.sender];
    }

    function toggleTask(uint _taskId) external {
        require(_taskId < userTasks[msg.sender].length, "Invalid Task ID");
        Task storage task = userTasks[msg.sender][_taskId];
        task.completed = !task.completed;
        emit TaskToggled(msg.sender, _taskId, task.completed);
    }

    function deleteTask(uint _taskId) external {
        require(_taskId < userTasks[msg.sender].length, "Invalid Task ID");
        uint lastIndex = userTasks[msg.sender].length - 1;
        if (_taskId != lastIndex) {
            userTasks[msg.sender][_taskId] = userTasks[msg.sender][lastIndex];
            userTasks[msg.sender][_taskId].id = _taskId;
        }
        userTasks[msg.sender].pop();
        emit TaskDeleted(msg.sender, _taskId);
    }
}
