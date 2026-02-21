# My First Smart Contract — Gym Membership

A simple Ethereum smart contract written in Solidity to manage gym memberships on-chain.  
This contract allows adding members, tracking their membership type, fees, and status.

---

## Features

- Add new gym members  
- Store member details (name, type, fee, join date)  
- Track active/inactive membership status  
- Retrieve membership fee by name  
- Get total number of members  

---

## Smart Contract Details

### Contract Name
`GymMembership`

### Data Structures

#### Member Struct
Stores all member information:

- `name` → Member name  
- `membershipType` → Bronze / Silver / Gold  
- `joinDate` → Timestamp of joining  
- `monthlyFee` → Membership fee  
- `isActive` → Membership status  

---

## Functions

### 1. Join Gym
```solidity
function joinGym(string memory _name, string memory _type, uint256 _fee)
```
Adds a new member to the gym.

---

### 2. Get Membership Fee
```solidity
function getMemberShipFee(string memory _name) public view returns (uint256)
```
Returns the monthly fee of a member.

---

### 3. Cancel Membership
```solidity
function cancelMemberShip(string memory _name)
```
Marks a member as inactive.

---

### 4. Get Total Members
```solidity
function getTotalMembers() public view returns (uint256)
```
Returns total registered members.

---

## Built With

- Solidity ^0.8.19  
- Remix IDE  

---

## Author

Nimra

## Author

Nimra
