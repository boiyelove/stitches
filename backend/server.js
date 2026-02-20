const express = require('express');
const http = require('http');
const socketIo = require('socket.io');
const cors = require('cors');
const { v4: uuidv4 } = require('uuid');

const app = express();
const server = http.createServer(app);
const io = socketIo(server, {
  cors: {
    origin: "*",
    methods: ["GET", "POST"]
  }
});

app.use(cors());
app.use(express.json());

// In-memory data store
let auctions = [
  {
    id: '1',
    title: 'Vintage Rolex Submariner',
    description: 'Rare 1960s Rolex Submariner in excellent condition.',
    category: 'Fashion',
    startingBid: 5000,
    currentBid: 8500,
    bidCount: 23,
    startTime: new Date(Date.now() - 2 * 24 * 60 * 60 * 1000).toISOString(),
    endTime: new Date(Date.now() + 3 * 60 * 60 * 1000).toISOString(),
    sellerId: 'seller1',
    sellerName: 'John Doe',
    status: 'active',
    images: [
      { id: '1', url: 'https://picsum.photos/800/600?random=1', isPrimary: true }
    ]
  },
  {
    id: '2',
    title: 'MacBook Pro 16" M3 Max',
    description: 'Brand new sealed MacBook Pro with M3 Max chip.',
    category: 'Electronics',
    startingBid: 2500,
    currentBid: 3200,
    bidCount: 15,
    startTime: new Date(Date.now() - 24 * 60 * 60 * 1000).toISOString(),
    endTime: new Date(Date.now() + 12 * 60 * 60 * 1000).toISOString(),
    sellerId: 'seller2',
    sellerName: 'Tech Store',
    status: 'active',
    images: [
      { id: '2', url: 'https://picsum.photos/800/600?random=2', isPrimary: true }
    ]
  },
  {
    id: '3',
    title: 'Rare Pokemon Card Collection',
    description: 'First edition Charizard and other rare cards.',
    category: 'Collectibles',
    startingBid: 1000,
    currentBid: 4500,
    bidCount: 42,
    startTime: new Date(Date.now() - 3 * 24 * 60 * 60 * 1000).toISOString(),
    endTime: new Date(Date.now() + 45 * 60 * 1000).toISOString(),
    sellerId: 'seller3',
    sellerName: 'Card Collector',
    status: 'active',
    images: [
      { id: '3', url: 'https://picsum.photos/800/600?random=3', isPrimary: true }
    ]
  }
];

let bids = [];

// REST API Endpoints
app.get('/api/auctions', (req, res) => {
  res.json(auctions);
});

app.get('/api/auctions/:id', (req, res) => {
  const auction = auctions.find(a => a.id === req.params.id);
  if (auction) {
    res.json(auction);
  } else {
    res.status(404).json({ error: 'Auction not found' });
  }
});

app.get('/api/auctions/:id/bids', (req, res) => {
  const auctionBids = bids.filter(b => b.auctionId === req.params.id);
  res.json(auctionBids);
});

// WebSocket connection handling
io.on('connection', (socket) => {
  console.log('Client connected:', socket.id);

  // Join auction room
  socket.on('join_auction', (auctionId) => {
    socket.join(`auction_${auctionId}`);
    console.log(`Client ${socket.id} joined auction ${auctionId}`);
  });

  // Leave auction room
  socket.on('leave_auction', (auctionId) => {
    socket.leave(`auction_${auctionId}`);
    console.log(`Client ${socket.id} left auction ${auctionId}`);
  });

  // Place bid
  socket.on('place_bid', (data) => {
    const { auctionId, amount, bidderId, bidderName } = data;
    
    const auction = auctions.find(a => a.id === auctionId);
    if (!auction) {
      socket.emit('bid_error', { message: 'Auction not found' });
      return;
    }

    if (amount <= auction.currentBid) {
      socket.emit('bid_error', { message: 'Bid must be higher than current bid' });
      return;
    }

    // Update auction
    auction.currentBid = amount;
    auction.bidCount += 1;

    // Create bid record
    const bid = {
      id: uuidv4(),
      auctionId,
      bidderId,
      bidderName,
      amount,
      timestamp: new Date().toISOString()
    };
    bids.push(bid);

    // Broadcast to all clients in auction room
    io.to(`auction_${auctionId}`).emit('bid_placed', {
      auction,
      bid
    });

    console.log(`Bid placed on auction ${auctionId}: $${amount}`);
  });

  socket.on('disconnect', () => {
    console.log('Client disconnected:', socket.id);
  });
});

const PORT = process.env.PORT || 3000;
server.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
  console.log(`WebSocket server ready`);
});
