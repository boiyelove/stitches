# Phase 2 Implementation Plan
# Auctioneer - Critical Gaps

**Version**: 1.0.0  
**Date**: February 1, 2026  
**Duration**: 9 weeks  
**Status**: Ready for Development  
**Target Journey Coverage**: 85%

---

## Overview

Phase 2 addresses 4 critical P0 gaps identified in user journey triage to improve journey completeness from 65% to 85%.

**Goals**:
- Complete transaction loop with order tracking
- Improve user activation with onboarding
- Enable buyer-seller communication
- Prevent seller errors with listing preview

**Impact**:
- Sarah (Buyer): 70% → 85%
- Mike (Seller): 60% → 80%

---

## Sprint Breakdown

### Sprint 1-2: Onboarding & Education (2 weeks)

**Feature**: First-time user onboarding flow  
**Priority**: P0  
**Effort**: 2 weeks  
**Personas**: Sarah ✅, Mike ✅

#### Week 1: Design & Core Flow

**Tasks**:
1. Design onboarding screens (3 screens)
   - Welcome screen with app benefits
   - Role selection (Buy/Sell/Both)
   - Feature highlights carousel
   
2. Create data models
   - OnboardingState model
   - UserRole enum
   
3. Create onboarding provider
   - Track onboarding completion
   - Save role preference
   - Skip functionality
   
4. Implement welcome screen
   - App logo and tagline
   - Key benefits (3-4 points)
   - "Get Started" and "Skip" buttons

**Deliverables**:
- 3 screen designs
- OnboardingProvider with state
- Welcome screen implementation

**Acceptance Criteria**:
- Welcome screen displays on first launch only
- Can skip at any point
- State persists in SharedPreferences

#### Week 2: Tutorial & Integration

**Tasks**:
1. Implement role selection screen
   - Three cards: Buyer, Seller, Both
   - Visual icons for each role
   - Save selection to user profile
   
2. Implement feature highlights
   - PageView with 3-4 screens
   - Browse auctions tutorial
   - Place bids tutorial
   - Create listings tutorial (if seller)
   - Dot indicators
   
3. Add tutorial replay
   - Settings menu item
   - Reset onboarding state
   
4. Integration and testing
   - Update main.dart routing
   - Add onboarding check on app launch
   - Unit tests for OnboardingProvider
   - Widget tests for screens

**Deliverables**:
- Role selection screen
- Feature highlights carousel
- Tutorial replay functionality
- Tests (3 unit, 3 widget)

**Acceptance Criteria**:
- Role selection saves to user profile
- Tutorial shows key features
- Can replay from settings
- All tests passing

**Success Metrics**:
- Onboarding completion rate: >70%
- Tutorial skip rate: <40%
- Role selection rate: >80%

---

### Sprint 3-5: Order Management & Shipping (3 weeks)

**Feature**: Order tracking and shipping workflow  
**Priority**: P0  
**Effort**: 3 weeks  
**Personas**: Sarah ✅, Mike ✅

#### Week 3: Data Models & Backend

**Tasks**:
1. Update Order model
   - Add status enum (payment_received, shipped, delivered, completed)
   - Add trackingNumber field
   - Add carrier field (UPS, FedEx, USPS, Other)
   - Add shippedAt, deliveredAt timestamps
   - Add JSON serialization
   
2. Update backend API
   - PATCH /api/orders/:id/ship endpoint
   - Add tracking number validation
   - Update order status
   - Emit WebSocket event for status change
   
3. Create OrderTrackingService
   - Update order status
   - Add tracking information
   - Get order timeline
   - Validate tracking numbers
   
4. Update OrderProvider
   - Add updateOrderStatus method
   - Add addTrackingInfo method
   - Listen to WebSocket status updates

**Deliverables**:
- Enhanced Order model
- Backend shipping endpoints
- OrderTrackingService
- Updated OrderProvider

**Acceptance Criteria**:
- Order model supports all statuses
- Backend validates tracking numbers
- WebSocket broadcasts status changes
- Provider updates in real-time

#### Week 4: Seller Shipping UI

**Tasks**:
1. Create shipping form screen
   - Carrier selection dropdown
   - Tracking number input
   - Validation (alphanumeric, 10-30 chars)
   - "Mark as Shipped" button
   
2. Update My Orders screen (seller view)
   - Show orders pending shipment
   - "Ship Order" button
   - Order status badges
   - Filter by status
   
3. Add shipping workflow
   - Navigate from order to shipping form
   - Submit tracking info
   - Show confirmation
   - Update order list
   
4. Add notifications
   - Notify buyer when shipped
   - Include tracking number
   - Deep link to order details

**Deliverables**:
- Shipping form screen
- Updated My Orders screen
- Shipping workflow
- Notification integration

**Acceptance Criteria**:
- Sellers can add tracking info
- Validation prevents invalid entries
- Buyers receive notification
- Order status updates immediately

#### Week 5: Buyer Tracking UI & Timeline

**Tasks**:
1. Create order detail screen enhancement
   - Order timeline widget
   - Status progress indicator
   - Tracking number display (clickable)
   - Carrier logo/icon
   - Estimated delivery (optional)
   
2. Implement order timeline
   - Show all status changes
   - Timestamps for each event
   - Visual progress bar
   - Current status highlighted
   
3. Add tracking number integration
   - Make tracking number clickable
   - Open carrier website in browser
   - Support UPS, FedEx, USPS links
   
4. Testing and polish
   - Unit tests for OrderTrackingService
   - Widget tests for timeline
   - Integration tests for workflow
   - Error handling

**Deliverables**:
- Enhanced order detail screen
- Order timeline widget
- Carrier link integration
- Tests (5 unit, 4 widget, 2 integration)

**Acceptance Criteria**:
- Timeline shows all order events
- Tracking number opens carrier site
- Status updates in real-time
- All tests passing

**Success Metrics**:
- Orders with tracking: >85%
- Tracking clicks: >60%
- Delivery confirmation: >80%
- Seller fulfillment time: <48 hours

---

### Sprint 6-8: Communication System (3 weeks)

**Feature**: In-app buyer-seller messaging  
**Priority**: P0  
**Effort**: 3 weeks  
**Personas**: Sarah ✅, Mike ✅

#### Week 6: Data Models & Backend

**Tasks**:
1. Create Message model
   - id, orderId, senderId, receiverId
   - content (text)
   - imageUrls (optional, max 3)
   - timestamp, read status
   - JSON serialization
   
2. Create ChatThread model
   - id, orderId, participants
   - lastMessage, unreadCount
   - createdAt, updatedAt
   
3. Backend messaging API
   - POST /api/orders/:id/messages - Send message
   - GET /api/orders/:id/messages - Get chat history
   - PATCH /api/messages/:id/read - Mark as read
   - WebSocket events (message_sent, message_read)
   
4. Create MessagingService
   - Send message
   - Get chat history
   - Mark messages as read
   - Upload images
   - WebSocket integration

**Deliverables**:
- Message and ChatThread models
- Backend messaging endpoints
- MessagingService
- WebSocket handlers

**Acceptance Criteria**:
- Messages persist in database
- WebSocket delivers in real-time
- Image upload works (max 3)
- Read receipts update

#### Week 7: Chat UI

**Tasks**:
1. Create chat screen
   - Message list (scrollable)
   - Message bubbles (sender/receiver)
   - Timestamp display
   - Image thumbnails
   - Loading states
   
2. Create message input widget
   - Text input field
   - Send button
   - Image picker button
   - Character limit (500 chars)
   - Image preview before send
   
3. Create MessageProvider
   - Load chat history
   - Send message
   - Listen to WebSocket
   - Update read status
   - Handle image uploads
   
4. Add chat navigation
   - "Contact Seller/Buyer" button on order screen
   - Navigate to chat with order context
   - Back navigation

**Deliverables**:
- Chat screen with message list
- Message input widget
- MessageProvider
- Navigation integration

**Acceptance Criteria**:
- Messages display in chronological order
- Can send text and images
- Real-time message delivery
- Smooth scrolling

#### Week 8: Notifications & Polish

**Tasks**:
1. Add message notifications
   - Push notification on new message
   - Unread badge on chat icon
   - Deep link to chat screen
   - Notification preferences
   
2. Add chat features
   - Image full-screen view
   - Copy message text
   - Message timestamps
   - "Typing..." indicator (optional)
   
3. Update order screens
   - Show chat icon/button
   - Unread message indicator
   - Last message preview
   
4. Testing and polish
   - Unit tests for MessagingService
   - Widget tests for chat UI
   - Integration tests for workflow
   - Error handling
   - Empty states

**Deliverables**:
- Message notifications
- Enhanced chat features
- Updated order screens
- Tests (6 unit, 5 widget, 3 integration)

**Acceptance Criteria**:
- Notifications work reliably
- Images display correctly
- Chat accessible from orders
- All tests passing

**Success Metrics**:
- Messages per order: >2
- Response time: <24 hours
- Message satisfaction: >4.5/5
- Image attachment usage: >20%

---

### Sprint 9: Listing Preview (1 week)

**Feature**: Preview listing before publishing  
**Priority**: P0  
**Effort**: 1 week  
**Personas**: Mike ✅

#### Week 9: Preview & Polish

**Tasks**:
1. Create listing preview screen
   - Reuse auction detail screen layout
   - Show listing as buyers will see it
   - "Edit" and "Publish" buttons
   - Preview mode indicator
   
2. Update list item flow
   - Add "Preview" button after form
   - Navigate to preview screen
   - Pass listing data
   - Handle edit navigation
   
3. Add draft functionality
   - Save listing as draft
   - Load draft on return
   - Clear draft on publish
   - Draft indicator in My Auctions
   
4. Testing and integration
   - Widget tests for preview screen
   - Integration tests for flow
   - Update existing tests
   - Final Phase 2 testing

**Deliverables**:
- Listing preview screen
- Updated list item flow
- Draft functionality
- Tests (3 widget, 2 integration)

**Acceptance Criteria**:
- Preview matches actual listing
- Can edit from preview
- Draft saves automatically
- Cannot publish invalid listing

**Success Metrics**:
- Preview usage: >60%
- Edit from preview: >30%
- Listing errors: <5%

---

## Technical Architecture

### New Models

```dart
// Onboarding
enum UserRole { buyer, seller, both }

class OnboardingState {
  final bool completed;
  final UserRole? selectedRole;
  final bool tutorialShown;
}

// Order Tracking
enum OrderStatus {
  paymentReceived,
  shipped,
  delivered,
  completed
}

enum Carrier { ups, fedex, usps, other }

class OrderTracking {
  final String trackingNumber;
  final Carrier carrier;
  final DateTime shippedAt;
  final DateTime? deliveredAt;
}

// Messaging
class Message {
  final String id;
  final String orderId;
  final String senderId;
  final String receiverId;
  final String content;
  final List<String> imageUrls;
  final DateTime timestamp;
  final bool read;
}

class ChatThread {
  final String id;
  final String orderId;
  final List<String> participants;
  final Message? lastMessage;
  final int unreadCount;
}
```

### New Services

```dart
// lib/services/onboarding_service.dart
class OnboardingService {
  Future<bool> isOnboardingComplete();
  Future<void> completeOnboarding(UserRole role);
  Future<void> resetOnboarding();
}

// lib/services/order_tracking_service.dart
class OrderTrackingService {
  Future<void> markAsShipped(String orderId, String tracking, Carrier carrier);
  Future<void> markAsDelivered(String orderId);
  Future<List<OrderEvent>> getOrderTimeline(String orderId);
  String getCarrierTrackingUrl(Carrier carrier, String tracking);
}

// lib/services/messaging_service.dart
class MessagingService {
  Future<void> sendMessage(String orderId, String content, List<File>? images);
  Future<List<Message>> getChatHistory(String orderId);
  Future<void> markAsRead(String messageId);
  Stream<Message> messageStream(String orderId);
}
```

### New Providers

```dart
// lib/providers/onboarding_provider.dart
@riverpod
class OnboardingNotifier extends _$OnboardingNotifier {
  @override
  OnboardingState build() => OnboardingState.initial();
  
  Future<void> completeOnboarding(UserRole role);
  Future<void> skipOnboarding();
}

// lib/providers/order_tracking_provider.dart
@riverpod
class OrderTrackingNotifier extends _$OrderTrackingNotifier {
  Future<void> shipOrder(String orderId, String tracking, Carrier carrier);
  Future<List<OrderEvent>> getTimeline(String orderId);
}

// lib/providers/message_provider.dart
@riverpod
class MessageNotifier extends _$MessageNotifier {
  @override
  List<Message> build(String orderId) => [];
  
  Future<void> sendMessage(String content, List<File>? images);
  Future<void> loadHistory();
  void listenToMessages();
}
```

### New Screens

```dart
// lib/screens/onboarding/
- welcome_screen.dart
- role_selection_screen.dart
- feature_highlights_screen.dart

// lib/screens/orders/
- shipping_form_screen.dart
- order_detail_screen.dart (enhanced)
- order_timeline_widget.dart

// lib/screens/messaging/
- chat_screen.dart
- message_input_widget.dart
- message_bubble_widget.dart

// lib/screens/listing/
- listing_preview_screen.dart
```

---

## Backend Updates

### New API Endpoints

```javascript
// Order Tracking
PATCH /api/orders/:id/ship
Body: { trackingNumber, carrier }

GET /api/orders/:id/timeline
Response: [{ status, timestamp, details }]

// Messaging
POST /api/orders/:id/messages
Body: { content, imageUrls }

GET /api/orders/:id/messages
Response: [{ id, senderId, content, timestamp, read }]

PATCH /api/messages/:id/read
```

### WebSocket Events

```javascript
// Order Tracking
'order_status_changed' - { orderId, status, timestamp }

// Messaging
'message_sent' - { orderId, message }
'message_read' - { messageId, readAt }
'user_typing' - { orderId, userId } (optional)
```

---

## Testing Strategy

### Unit Tests (20 tests)
- OnboardingService (3 tests)
- OrderTrackingService (5 tests)
- MessagingService (6 tests)
- Model serialization (6 tests)

### Widget Tests (15 tests)
- Onboarding screens (3 tests)
- Order tracking UI (4 tests)
- Chat UI (5 tests)
- Preview screen (3 tests)

### Integration Tests (7 tests)
- Onboarding flow (1 test)
- Order tracking flow (2 tests)
- Messaging flow (3 tests)
- Preview flow (1 test)

**Total**: 42 new tests

---

## Dependencies

### New Packages

```yaml
dependencies:
  # Image handling
  image_picker: ^1.0.0 (already added)
  
  # URL launcher for tracking links
  url_launcher: ^6.2.0
  
  # Optional: Better messaging UI
  flutter_chat_ui: ^1.6.0 (consider)
```

---

## Risk Mitigation

### Risk 1: Messaging Complexity
- **Mitigation**: Use proven WebSocket patterns, thorough testing
- **Fallback**: Implement basic messaging first, enhance later

### Risk 2: Image Upload Performance
- **Mitigation**: Compress images before upload, show progress
- **Fallback**: Limit to 1 image initially

### Risk 3: Real-time Sync Issues
- **Mitigation**: Implement retry logic, offline queue
- **Fallback**: Polling as backup

### Risk 4: Timeline
- **Mitigation**: Weekly check-ins, adjust scope if needed
- **Fallback**: Move listing preview to Phase 3 if needed

---

## Success Criteria

### Phase 2 Complete When:
- ✅ All 4 features implemented
- ✅ 42 tests passing
- ✅ Zero analyzer errors
- ✅ Journey coverage: 85%
- ✅ All success metrics met
- ✅ Beta testing complete

### Metrics to Track:
- Onboarding completion: >70%
- Orders with tracking: >85%
- Messages per order: >2
- Preview usage: >60%

---

## Rollout Plan

### Week 9: Internal Testing
- Development team testing
- Fix critical bugs
- Performance optimization

### Week 10: Beta Testing
- Release to 50 beta users
- Gather feedback
- Monitor metrics
- Fix issues

### Week 11: Production Release
- Gradual rollout (10% → 50% → 100%)
- Monitor crash reports
- Track success metrics
- Prepare Phase 3

---

## Next Steps

1. **Approve Plan**: Review and approve Phase 2 scope
2. **Allocate Resources**: Assign developers
3. **Setup Environment**: Configure backend, database
4. **Begin Sprint 1**: Start onboarding implementation
5. **Weekly Sync**: Track progress, adjust as needed

---

**Document Status**: Ready for Approval  
**Estimated Start**: February 2026  
**Estimated Completion**: April 2026 (9 weeks)  
**Next Review**: After Sprint 2
