# Backend API Specification

## Base URL
`http://localhost:8000/api`

## Authentication Endpoints

### POST /auth/login
Login for both admin and voter
```json
Request:
{
  "email": "user@example.com",
  "password": "password123",
  "role": "voter" | "admin"
}

Response:
{
  "token": "jwt_token_here",
  "user": {
    "id": "user_id",
    "email": "user@example.com",
    "role": "voter"
  }
}
```

## Voter Endpoints

### GET /voter/{id}
Get voter details

### POST /voter/verify
Verify voter eligibility

## Parties & Candidates

### GET /parties
Get all parties

### GET /candidates
Get all candidates

### POST /admin/party
Register new party (Admin only)

### POST /admin/candidate
Register new candidate (Admin only)

## Voting Endpoints

### POST /vote/cast
Cast a vote
```json
Request:
{
  "candidate_id": "candidate_id",
  "voter_id": "voter_id"
}

Response:
{
  "success": true,
  "vote_hash": "blockchain_hash",
  "transaction_id": "tx_id"
}
```

### GET /vote/status
Check if user has voted

## Results Endpoints

### GET /results
Get election results
```json
Response:
{
  "results": [
    {
      "candidate_id": "1",
      "candidate_name": "John Doe",
      "party_name": "Democratic Party",
      "vote_count": 1250
    }
  ],
  "total_votes": 2230
}
```

## Required Backend Stack

### Option A: FastAPI (Python)
- FastAPI
- Uvicorn
- Supabase Python SDK
- Web3.py for blockchain
- JWT for authentication

### Option B: Node.js
- Express.js
- Supabase JS SDK
- Ethers.js for blockchain
- JWT for authentication

## Database (Supabase)
Tables needed:
- users
- voters
- admins
- parties
- candidates
- votes
- vote_hashes

## Blockchain Integration
- Smart contract deployment (Hardhat)
- Vote casting function
- Result retrieval
- Hash verification