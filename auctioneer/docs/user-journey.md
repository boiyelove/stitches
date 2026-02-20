# Auctioneer App - User Journey Map

## Complete End-to-End User Journeys

### Journey 1: New User Onboarding and First Auction Browse

**Goal**: User discovers the app, browses auctions, and explores features

**Steps**:
1. User opens the app
2. Splash screen displays for 3 seconds with branding
3. User lands on Home Screen showing live auctions
4. User scrolls through auction listings
5. User views auction details (price, time remaining, status)
6. User taps on an auction card
7. User views detailed auction information with image gallery
8. User scrolls through bid history
9. User returns to home screen
10. User explores bottom navigation tabs

**Current Status**: Partially working (navigation works, data is static)

**Pain Points**:
- No user account creation
- No personalized recommendations
- Static data doesn't reflect real auctions

---

### Journey 2: Searching for Specific Items

**Goal**: User wants to find a specific type of item

**Steps**:
1. User is on Home Screen
2. User taps search bar or search icon in bottom navigation
3. Search Screen opens with keyboard focus
4. User types search query (e.g., "Rolex watches")
5. Search results appear as user types
6. User can filter by category, price range, or time remaining
7. User taps on a search result
8. User views auction detail screen
9. User can save item to watchlist

**Current Status**: Not working (UI only, no search logic)

**Pain Points**:
- No search functionality
- No autocomplete suggestions
- No search history
- No filters

---

### Journey 3: Placing a Bid on an Auction

**Goal**: User wants to bid on an item they're interested in

**Steps**:
1. User browses auctions on Home Screen
2. User taps on an auction they like
3. Auction Detail Screen displays with current bid and countdown
4. User reviews item description and photos
5. User checks bid history to understand competition
6. User enters bid amount in input field
7. System validates bid (must be higher than current bid + minimum increment)
8. User taps "Place Bid" button
9. Confirmation dialog appears
10. User confirms bid
11. System processes bid
12. Success message displays
13. User becomes highest bidder
14. Countdown timer updates in real-time
15. User receives notification if outbid

**Current Status**: Not working (UI only, no bid logic)

**Pain Points**:
- No bid validation
- No confirmation dialog
- No real-time updates
- No notifications
- No authentication required

---

### Journey 4: Listing an Item for Auction

**Goal**: User wants to sell an item through auction

**Steps**:
1. User taps "List Item" floating button on Home Screen or bottom navigation
2. List Item Screen opens
3. User enters item name
4. User writes detailed description
5. User taps "Upload Photos" button
6. Image picker opens
7. User selects multiple photos from gallery or takes new photos
8. Photos display as thumbnails with option to remove
9. User selects category from dropdown
10. User enters starting bid amount
11. User selects auction duration (1, 3, 7, or 14 days)
12. User reviews all information
13. User taps "List Item" button
14. System validates all fields
15. Confirmation screen shows auction details
16. User confirms listing
17. Auction goes live
18. User receives confirmation
19. Auction appears in "My Auctions" tab

**Current Status**: Not working (UI only, no functionality)

**Pain Points**:
- No image upload
- No form validation
- No preview before listing
- No authentication
- No backend to store listing

---

### Journey 5: Managing My Auctions

**Goal**: User wants to track their active listings and bids

**Steps**:
1. User taps "My Auctions" in bottom navigation
2. My Auctions Screen opens showing two tabs
3. User views "My Auctions" tab (items they're selling)
4. User sees list of active auctions with highest bids
5. User taps on an auction to view details
6. User can see all bids and bidder information
7. User switches to "My Bids" tab
8. User sees all auctions they've bid on
9. User can see their bid status (winning/outbid)
10. User can quickly rebid on items where they're outbid
11. User receives notifications for auction updates

**Current Status**: Partially working (UI and navigation work, data is static)

**Pain Points**:
- No real data
- No bid status indicators
- No quick rebid functionality
- No notifications
- Cannot edit or cancel listings

---

### Journey 6: Winning an Auction

**Goal**: User wins an auction and completes the transaction

**Steps**:
1. User is highest bidder as countdown reaches zero
2. Auction ends automatically
3. User receives "Congratulations" notification
4. User opens app and sees "Won" badge on auction
5. User taps on won auction
6. Auction Detail Screen shows "You Won!" message
7. User sees seller contact information
8. User can proceed to payment
9. Payment screen opens with total amount
10. User enters payment details
11. User confirms payment
12. Payment processes
13. User receives confirmation and receipt
14. Seller receives notification to ship item
15. User can track shipping status
16. User receives item
17. User can leave review for seller

**Current Status**: Not implemented

**Pain Points**:
- No auction end logic
- No payment integration
- No messaging system
- No shipping tracking
- No review system

---

### Journey 7: Profile Management and Settings

**Goal**: User wants to manage their account and preferences

**Steps**:
1. User taps "Profile" in bottom navigation
2. Profile Screen displays user information
3. User taps "Edit Profile" button
4. Edit Profile Screen opens
5. User can update name, email, phone, profile photo
6. User saves changes
7. User returns to Profile Screen
8. User taps "Notifications" in settings
9. User can toggle notification preferences
10. User taps "Privacy" settings
11. User can manage data sharing preferences
12. User taps "Security" settings
13. User can change password or enable 2FA
14. User taps "Help" for support
15. Help center opens with FAQs and contact options

**Current Status**: Not working (UI only, no functionality)

**Pain Points**:
- No edit functionality
- No settings screens
- No help center
- No authentication to manage

---

### Journey 8: Receiving Notifications

**Goal**: User stays informed about auction activity

**Notification Triggers**:
1. Outbid on an auction
2. Auction ending soon (1 hour, 15 minutes, 5 minutes)
3. Won an auction
4. New bid on user's listing
5. Item sold successfully
6. Payment received
7. Item shipped
8. New items in watched categories
9. Price drop on watched items

**Steps**:
1. Trigger event occurs
2. Push notification sent to user's device
3. User taps notification
4. App opens to relevant screen
5. User takes appropriate action

**Current Status**: Not implemented

**Pain Points**:
- No notification system
- No push notification setup
- No in-app notification center

---

### Journey 9: Category Filtering and Exploration

**Goal**: User wants to browse specific categories

**Steps**:
1. User is on Home Screen
2. User taps on category chip (e.g., "Electronics")
3. Auction list filters to show only electronics
4. User can see filter applied in UI
5. User scrolls through filtered results
6. User can apply additional filters (price, time, condition)
7. User can sort results (ending soon, newly listed, price)
8. User taps on an auction to view details
9. User can clear filters to see all auctions

**Current Status**: Not working (UI only, no filter logic)

**Pain Points**:
- No filtering functionality
- No sorting options
- No advanced filters
- No filter persistence

---

### Journey 10: Watchlist Management

**Goal**: User wants to save items for later viewing

**Steps**:
1. User views an auction they're interested in
2. User taps heart/bookmark icon
3. Item added to watchlist
4. Visual confirmation appears
5. User navigates to watchlist (new tab or profile section)
6. User sees all saved items
7. User can see status updates (price changes, time remaining)
8. User receives notifications for watchlist items
9. User can remove items from watchlist
10. User can quickly bid from watchlist

**Current Status**: Not implemented

**Pain Points**:
- No watchlist feature
- No save functionality
- No watchlist notifications

---

## User Journey Summary

### Implemented Journeys
- Journey 1: Partially (navigation only)
- Journey 5: Partially (UI only)

### Not Implemented Journeys
- Journey 2: Search
- Journey 3: Bidding
- Journey 4: Listing items
- Journey 6: Winning auctions
- Journey 7: Profile management
- Journey 8: Notifications
- Journey 9: Filtering
- Journey 10: Watchlist

### Critical Path Journeys (Priority Order)
1. Journey 3: Placing bids (core functionality)
2. Journey 4: Listing items (core functionality)
3. Journey 5: Managing auctions (core functionality)
4. Journey 2: Search (user experience)
5. Journey 8: Notifications (engagement)
6. Journey 6: Winning auctions (transaction completion)
7. Journey 9: Category filtering (discovery)
8. Journey 10: Watchlist (engagement)
9. Journey 7: Profile management (account management)
