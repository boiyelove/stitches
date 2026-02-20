# Auctioneer Backend

Node.js backend with WebSocket support for real-time auction bidding.

## Features

- REST API for auction data
- WebSocket support for real-time bidding
- In-memory data store
- CORS enabled for Flutter app

## Installation

```bash
npm install
```

## Running the Server

```bash
npm start
```

Server will run on `http://localhost:3000`

## API Endpoints

### REST API

- `GET /api/auctions` - Get all auctions
- `GET /api/auctions/:id` - Get auction by ID
- `GET /api/auctions/:id/bids` - Get bids for an auction

### WebSocket Events

**Client to Server:**
- `join_auction` - Join an auction room
  ```json
  { "auctionId": "1" }
  ```

- `leave_auction` - Leave an auction room
  ```json
  { "auctionId": "1" }
  ```

- `place_bid` - Place a bid on an auction
  ```json
  {
    "auctionId": "1",
    "amount": 5000,
    "bidderId": "user123",
    "bidderName": "John Doe"
  }
  ```

**Server to Client:**
- `bid_placed` - Broadcast when a bid is placed
  ```json
  {
    "auction": { ... },
    "bid": { ... }
  }
  ```

- `bid_error` - Error message
  ```json
  {
    "message": "Error description"
  }
  ```

## Testing with Flutter App

Update the WebSocket URL in your Flutter app to:
```dart
Uri.parse('ws://localhost:3000')
```

For Android emulator, use:
```dart
Uri.parse('ws://10.0.2.2:3000')
```

For iOS simulator, use:
```dart
Uri.parse('ws://localhost:3000')
```

For physical device, use your computer's IP:
```dart
Uri.parse('ws://192.168.x.x:3000')
```

## Data Structure

### Auction
```json
{
  "id": "1",
  "title": "Vintage Rolex Submariner",
  "description": "Rare 1960s Rolex Submariner",
  "category": "Fashion",
  "startingBid": 5000,
  "currentBid": 8500,
  "bidCount": 23,
  "startTime": "2024-01-01T00:00:00.000Z",
  "endTime": "2024-01-02T00:00:00.000Z",
  "sellerId": "seller1",
  "sellerName": "John Doe",
  "status": "active",
  "images": [...]
}
```

### Bid
```json
{
  "id": "uuid",
  "auctionId": "1",
  "bidderId": "user123",
  "bidderName": "John Doe",
  "amount": 5000,
  "timestamp": "2024-01-01T00:00:00.000Z"
}
```
