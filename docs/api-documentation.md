# API Documentation

## Overview
This document describes the REST API endpoints used by the Repairs maintenance management application.

## Base URL
```
https://api.example.com/v1
```

## Authentication
All authenticated endpoints require a Bearer token in the Authorization header:
```
Authorization: Bearer <token>
```

## Endpoints

### Authentication

#### Login
```http
POST /auth/login
```

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

**Response (200 OK):**
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "1",
    "name": "John Doe",
    "email": "user@example.com",
    "role": "admin",
    "createdAt": "2026-01-31T00:00:00Z"
  }
}
```

#### Register
```http
POST /auth/register
```

**Request Body:**
```json
{
  "name": "John Doe",
  "email": "user@example.com",
  "password": "password123"
}
```

**Response (201 Created):**
```json
{
  "user": {
    "id": "1",
    "name": "John Doe",
    "email": "user@example.com",
    "role": "user",
    "createdAt": "2026-01-31T00:00:00Z"
  }
}
```

#### Logout
```http
POST /auth/logout
```

**Headers:** `Authorization: Bearer <token>`

**Response (200 OK):**
```json
{
  "message": "Logged out successfully"
}
```

#### Get Current User
```http
GET /auth/me
```

**Headers:** `Authorization: Bearer <token>`

**Response (200 OK):**
```json
{
  "id": "1",
  "name": "John Doe",
  "email": "user@example.com",
  "role": "admin",
  "createdAt": "2026-01-31T00:00:00Z"
}
```

### Assets

#### Get All Assets
```http
GET /assets
```

**Headers:** `Authorization: Bearer <token>`

**Response (200 OK):**
```json
{
  "assets": [
    {
      "id": "1",
      "name": "Generator A1",
      "type": "Equipment",
      "status": "Active",
      "location": "Building A",
      "serialNumber": "GEN-001",
      "purchaseDate": "2025-01-01T00:00:00Z",
      "createdAt": "2026-01-31T00:00:00Z"
    }
  ]
}
```

#### Get Single Asset
```http
GET /assets/:id
```

**Headers:** `Authorization: Bearer <token>`

**Response (200 OK):**
```json
{
  "id": "1",
  "name": "Generator A1",
  "type": "Equipment",
  "status": "Active",
  "location": "Building A",
  "serialNumber": "GEN-001",
  "purchaseDate": "2025-01-01T00:00:00Z",
  "createdAt": "2026-01-31T00:00:00Z"
}
```

#### Create Asset
```http
POST /assets
```

**Headers:** `Authorization: Bearer <token>`

**Request Body:**
```json
{
  "name": "Generator A1",
  "type": "Equipment",
  "status": "Active",
  "location": "Building A",
  "serialNumber": "GEN-001",
  "purchaseDate": "2025-01-01T00:00:00Z"
}
```

**Response (201 Created):**
```json
{
  "id": "1",
  "name": "Generator A1",
  "type": "Equipment",
  "status": "Active",
  "location": "Building A",
  "serialNumber": "GEN-001",
  "purchaseDate": "2025-01-01T00:00:00Z",
  "createdAt": "2026-01-31T00:00:00Z"
}
```

#### Update Asset
```http
PUT /assets/:id
```

**Headers:** `Authorization: Bearer <token>`

**Request Body:**
```json
{
  "name": "Generator A1 Updated",
  "status": "Maintenance"
}
```

**Response (200 OK):**
```json
{
  "id": "1",
  "name": "Generator A1 Updated",
  "type": "Equipment",
  "status": "Maintenance",
  "location": "Building A",
  "serialNumber": "GEN-001",
  "purchaseDate": "2025-01-01T00:00:00Z",
  "createdAt": "2026-01-31T00:00:00Z"
}
```

#### Delete Asset
```http
DELETE /assets/:id
```

**Headers:** `Authorization: Bearer <token>`

**Response (204 No Content)**

### Maintenance

#### Get All Tasks
```http
GET /maintenance/tasks
```

**Headers:** `Authorization: Bearer <token>`

**Response (200 OK):**
```json
{
  "tasks": [
    {
      "id": "1",
      "assetId": "1",
      "title": "Monthly Generator Check",
      "description": "Check oil levels and filters",
      "scheduledDate": "2026-02-01T00:00:00Z",
      "status": "Pending",
      "priority": "High",
      "createdAt": "2026-01-31T00:00:00Z"
    }
  ]
}
```

#### Create Task
```http
POST /maintenance/tasks
```

**Headers:** `Authorization: Bearer <token>`

**Request Body:**
```json
{
  "assetId": "1",
  "title": "Monthly Generator Check",
  "description": "Check oil levels and filters",
  "scheduledDate": "2026-02-01T00:00:00Z",
  "priority": "High"
}
```

**Response (201 Created):**
```json
{
  "id": "1",
  "assetId": "1",
  "title": "Monthly Generator Check",
  "description": "Check oil levels and filters",
  "scheduledDate": "2026-02-01T00:00:00Z",
  "status": "Pending",
  "priority": "High",
  "createdAt": "2026-01-31T00:00:00Z"
}
```

#### Get All Repairs
```http
GET /maintenance/repairs
```

**Headers:** `Authorization: Bearer <token>`

**Response (200 OK):**
```json
{
  "repairs": [
    {
      "id": "1",
      "assetId": "1",
      "description": "Replaced oil filter",
      "date": "2026-01-30T00:00:00Z",
      "cost": 150.00,
      "laborHours": 2,
      "status": "Completed",
      "createdAt": "2026-01-31T00:00:00Z"
    }
  ]
}
```

#### Create Repair
```http
POST /maintenance/repairs
```

**Headers:** `Authorization: Bearer <token>`

**Request Body:**
```json
{
  "assetId": "1",
  "description": "Replaced oil filter",
  "date": "2026-01-30T00:00:00Z",
  "cost": 150.00,
  "laborHours": 2
}
```

**Response (201 Created):**
```json
{
  "id": "1",
  "assetId": "1",
  "description": "Replaced oil filter",
  "date": "2026-01-30T00:00:00Z",
  "cost": 150.00,
  "laborHours": 2,
  "status": "Completed",
  "createdAt": "2026-01-31T00:00:00Z"
}
```

#### Delete Repair
```http
DELETE /maintenance/repairs/:id
```

**Headers:** `Authorization: Bearer <token>`

**Response (204 No Content)**

## Error Responses

### 400 Bad Request
```json
{
  "error": "Invalid request parameters",
  "message": "Email is required"
}
```

### 401 Unauthorized
```json
{
  "error": "Unauthorized",
  "message": "Invalid or expired token"
}
```

### 404 Not Found
```json
{
  "error": "Not found",
  "message": "Asset not found"
}
```

### 500 Internal Server Error
```json
{
  "error": "Internal server error",
  "message": "An unexpected error occurred"
}
```

## Rate Limiting
- 100 requests per minute per user
- 1000 requests per hour per user

## Notes
- All timestamps are in ISO 8601 format (UTC)
- All monetary values are in USD
- Token expires after 24 hours
