# Legal Village - Complete End-to-End User Journeys

## Overview
Legal Village is a pro bono legal services platform connecting clients with lawyers. The app includes an integrated audio player for background music/podcasts while using the app.

## User Personas

### 1. Client (Alex)
- Needs legal assistance
- Limited legal knowledge
- Looking for pro bono help
- Uses app to submit cases and communicate with lawyers

### 2. Lawyer (Sarah Chen)
- Offers pro bono legal services
- Manages multiple cases
- Needs efficient case management tools
- Can transfer cases to other lawyers

### 3. Admin
- Oversees platform operations
- Approves case transfers
- Manages user accounts

## Complete User Journeys

### Journey 1: Client Onboarding and Case Submission

#### Step 1: First Launch
1. User opens app for the first time
2. Welcome screen displays with two options:
   - "I need legal help" (Client)
   - "I want to offer legal help" (Lawyer)
3. User selects "I need legal help"

#### Step 2: Account Creation
1. Registration screen appears
2. User enters:
   - Full name
   - Email address
   - Phone number
   - Password
   - Confirm password
3. User accepts terms and conditions
4. User submits registration
5. Verification email sent
6. User verifies email
7. User logs in

#### Step 3: Profile Setup
1. User completes profile:
   - Upload profile photo (optional)
   - Add address
   - Add emergency contact
   - Set notification preferences
2. User saves profile
3. Dashboard loads

#### Step 4: Case Submission
1. User taps "Submit New Case" button
2. Case submission form appears:
   - Case title field
   - Detailed description (rich text editor)
   - Legal category dropdown (Family Law, Immigration, Housing, Employment, Criminal, Civil)
   - Urgency level (Low, Medium, High, Emergency)
   - Preferred contact method
3. User fills out form
4. User uploads supporting documents:
   - Tap "Choose Files" button
   - Select multiple files from device
   - Preview uploaded files
   - Remove files if needed
5. User reviews submission
6. User taps "Submit Case"
7. Loading indicator shows
8. Success message displays
9. Case ID generated and shown
10. User redirected to case tracking screen

#### Step 5: Case Assignment
1. System matches case with available lawyers
2. Lawyer receives notification
3. Lawyer reviews case details
4. Lawyer accepts case
5. Client receives notification of assignment
6. Client can view lawyer profile

### Journey 2: Client-Lawyer Communication

#### Step 1: Initial Contact
1. Client receives notification: "Sarah Chen has been assigned to your case"
2. Client taps notification
3. Case detail screen opens
4. Client sees lawyer profile card:
   - Name and photo
   - Specialization
   - Years of experience
   - Rating
   - "Message" button
5. Client taps "Message" button
6. Conversation screen opens

#### Step 2: Messaging
1. Client types first message
2. Client can:
   - Type text message
   - Attach files (documents, images)
   - Record voice message
   - Send location
3. Client taps send button
4. Message appears in conversation
5. Lawyer receives push notification
6. Lawyer reads message
7. Client sees "Read" status
8. Lawyer types response
9. Client sees typing indicator
10. Lawyer sends message
11. Client receives notification
12. Conversation continues

#### Step 3: Voice Call
1. Lawyer requests call in message
2. Client agrees to time
3. Scheduled call notification set
4. At scheduled time, call notification appears
5. Client joins call
6. In-app voice call begins
7. Call recorded (with consent)
8. Call ends
9. Call summary and recording saved to case
10. Transcription generated automatically

### Journey 3: Case Tracking and Updates

#### Step 1: Viewing Case Status
1. Client opens app
2. Bottom navigation shows "Cases" with badge (2)
3. Client taps "Cases"
4. Case list screen shows:
   - Active tab (1 case)
   - Pending tab (1 case)
   - Closed tab (0 cases)
5. Client taps active case
6. Case detail screen shows:
   - Case title and ID
   - Current status badge
   - Assigned lawyer info
   - Timeline of events
   - Uploaded documents
   - Conversation preview
   - Next steps

#### Step 2: Receiving Updates
1. Lawyer updates case status
2. Client receives push notification
3. Client opens notification
4. Case detail screen shows new status
5. Timeline updated with new entry
6. Client can view update details
7. Client can respond to update

#### Step 3: Document Review
1. Lawyer uploads new document
2. Client receives notification
3. Client opens case
4. New document appears in documents section
5. Client taps document
6. Document preview opens
7. Client can:
   - View document
   - Download document
   - Share document
   - Add comments
8. Client reviews and acknowledges

### Journey 4: Lawyer Onboarding and Dashboard

#### Step 1: Lawyer Registration
1. User selects "I want to offer legal help"
2. Registration form appears:
   - Personal information
   - Bar association number
   - Specializations (multiple select)
   - Years of experience
   - Upload credentials
   - Upload bar certificate
3. User submits application
4. Admin reviews application
5. Verification process (1-2 days)
6. Approval notification sent
7. Lawyer can log in

#### Step 2: Profile Setup
1. Lawyer completes detailed profile:
   - Professional photo
   - Bio and experience
   - Education history
   - Specializations
   - Languages spoken
   - Availability schedule
   - Pro bono hours commitment
2. Lawyer sets preferences:
   - Case types willing to handle
   - Maximum active cases
   - Notification settings
3. Profile published

#### Step 3: Dashboard Overview
1. Lawyer logs in
2. Dashboard displays:
   - Active cases count (3)
   - Pending requests count (1)
   - Closed cases count (5)
   - Total pro bono hours
   - Upcoming appointments
   - Recent messages
   - Quick actions
3. Lawyer can navigate to different sections

### Journey 5: Lawyer Case Management

#### Step 1: Reviewing New Case Request
1. Lawyer receives notification of new case match
2. Lawyer opens notification
3. Case preview shows:
   - Case title and description
   - Client information (limited)
   - Legal category
   - Urgency level
   - Uploaded documents
4. Lawyer reviews case details
5. Lawyer can:
   - Accept case
   - Decline case (with reason)
   - Request more information
6. Lawyer accepts case
7. Case moves to "Active" tab
8. Client notified of acceptance

#### Step 2: Managing Active Case
1. Lawyer opens active case
2. Case management screen shows:
   - Client information
   - Case timeline
   - Documents
   - Messages
   - Notes (private)
   - Tasks and deadlines
   - Status update options
3. Lawyer can:
   - Update case status
   - Add private notes
   - Upload documents
   - Schedule appointments
   - Set reminders
   - Request additional documents

#### Step 3: Updating Case Status
1. Lawyer taps "Update Status"
2. Status options appear:
   - Under Review
   - Information Gathering
   - In Progress
   - Awaiting Response
   - Resolved
   - Closed
3. Lawyer selects new status
4. Lawyer adds status note
5. Lawyer saves update
6. Client receives notification
7. Timeline updated

### Journey 6: Case Transfer Process

#### Step 1: Initiating Transfer
1. Lawyer realizes case requires different specialization
2. Lawyer opens case
3. Lawyer taps "Transfer Case" button
4. Transfer request form appears:
   - Reason for transfer (required)
   - Preferred specialization
   - Suggested lawyer (optional)
   - Urgency
   - Additional notes
5. Lawyer fills form
6. Lawyer submits transfer request
7. Admin receives notification

#### Step 2: Admin Review
1. Admin opens transfer request
2. Admin reviews:
   - Original lawyer's reason
   - Case details
   - Client needs
   - Available lawyers
3. Admin can:
   - Approve and assign to specific lawyer
   - Approve and let system match
   - Decline with reason
   - Request more information
4. Admin approves transfer
5. Admin selects new lawyer (David Lee)

#### Step 3: New Lawyer Acceptance
1. David Lee receives transfer notification
2. David reviews case details
3. David sees transfer reason
4. David can:
   - Accept transfer
   - Decline transfer (with reason)
5. David accepts transfer
6. Case transferred to David's dashboard

#### Step 4: Client Notification
1. Client receives notification:
   - "Your case has been transferred to David Lee"
   - Reason for transfer
   - New lawyer profile
2. Client can view new lawyer profile
3. Conversation history preserved
4. Client can message new lawyer
5. Transition complete

### Journey 7: Audio Player Integration

#### Step 1: Accessing Audio Player
1. User opens app (client or lawyer)
2. Mini player visible at bottom (above navigation)
3. Shows currently playing track:
   - Song/podcast title
   - Artist/creator name
   - Album art thumbnail
   - Play/pause button
   - Progress bar
4. User can tap mini player to expand

#### Step 2: Full Player Experience
1. User taps mini player
2. Full player screen slides up:
   - Large album art
   - Track title and artist
   - Progress bar with time stamps
   - Playback controls:
     - Previous track
     - Play/pause
     - Next track
   - Additional controls:
     - Shuffle toggle
     - Repeat mode (off/one/all)
     - Volume slider
     - Queue button
     - More options (speed, timer)
3. User can swipe down to minimize

#### Step 3: Managing Playlist Queue
1. User taps queue button
2. Queue screen shows:
   - Currently playing (highlighted)
   - Up next (ordered list)
   - Recently played
3. User can:
   - Reorder tracks (drag and drop)
   - Remove tracks from queue
   - Add tracks to queue
   - Clear queue
   - Save queue as playlist
4. Changes apply immediately

#### Step 4: Background Playback
1. User navigates to case list
2. Audio continues playing
3. Mini player remains visible
4. User can control playback from any screen
5. User minimizes app
6. Audio continues in background
7. Lock screen shows media controls
8. Notification shows playback controls
9. User can control from:
   - Lock screen
   - Notification
   - Control center
   - Bluetooth devices

#### Step 5: Playlist Management
1. User opens audio library
2. User sees:
   - Playlists
   - Albums
   - Artists
   - Recently played
   - Favorites
3. User creates new playlist:
   - Tap "Create Playlist"
   - Enter playlist name
   - Add description (optional)
   - Add cover image (optional)
4. User adds songs to playlist:
   - Browse library
   - Tap "Add to Playlist"
   - Select playlist
5. User can:
   - Edit playlist
   - Delete playlist
   - Share playlist
   - Download for offline

### Journey 8: Document Management

#### Step 1: Uploading Documents
1. User in case detail screen
2. User taps "Upload Document"
3. Document picker appears:
   - Camera (take photo)
   - Photo library
   - Files
   - Scan document
4. User selects source
5. User picks files (multiple selection)
6. Preview screen shows selected files
7. User adds document details:
   - Document type
   - Description
   - Tags
8. Upload progress shown
9. Documents added to case

#### Step 2: Viewing Documents
1. User opens case documents section
2. Documents listed with:
   - Thumbnail/icon
   - File name
   - Upload date
   - Uploaded by
   - File size
3. User taps document
4. Document viewer opens:
   - PDF viewer for PDFs
   - Image viewer for images
   - Preview for other types
5. User can:
   - Zoom in/out
   - Rotate
   - Share
   - Download
   - Print
   - Delete (if owner)

#### Step 3: Document Collaboration
1. Lawyer uploads annotated document
2. Client receives notification
3. Client opens document
4. Annotations visible:
   - Highlights
   - Comments
   - Signatures
5. Client can add own annotations
6. Version history maintained
7. All parties see latest version

### Journey 9: Notifications and Alerts

#### Step 1: Notification Types
1. Case assignment notification
2. New message notification
3. Case status update notification
4. Document upload notification
5. Appointment reminder notification
6. Case transfer notification
7. System announcement notification

#### Step 2: Notification Interaction
1. User receives push notification
2. Notification shows:
   - Icon
   - Title
   - Message preview
   - Time
   - Action buttons
3. User can:
   - Tap to open relevant screen
   - Swipe to dismiss
   - Quick reply (for messages)
   - Mark as read
4. In-app notification center shows all notifications
5. User can filter by type
6. User can mark all as read

#### Step 3: Notification Preferences
1. User opens settings
2. User navigates to notifications
3. User can toggle:
   - Push notifications
   - Email notifications
   - SMS notifications
4. User can customize per type:
   - Messages (immediate)
   - Case updates (immediate)
   - Reminders (scheduled)
   - Marketing (off)
5. User sets quiet hours
6. User saves preferences

### Journey 10: Search and Discovery

#### Step 1: Searching Cases
1. User taps search icon
2. Search screen appears
3. User can search by:
   - Case title
   - Case ID
   - Lawyer name
   - Keywords
   - Date range
4. Search results show:
   - Matching cases
   - Relevance score
   - Quick preview
5. User taps result to open case

#### Step 2: Finding Lawyers (Admin Feature)
1. Admin needs to assign case
2. Admin opens lawyer search
3. Admin filters by:
   - Specialization
   - Availability
   - Rating
   - Location
   - Language
   - Experience level
4. Results show matching lawyers
5. Admin views lawyer profiles
6. Admin assigns case

#### Step 3: Advanced Filtering
1. User opens case list
2. User taps filter icon
3. Filter options appear:
   - Status (multiple select)
   - Date range
   - Legal category
   - Urgency level
   - Lawyer assigned
4. User applies filters
5. List updates with filtered results
6. User can save filter preset
7. User can clear filters

## Key Features Summary

### Client Features
1. Case submission with document upload
2. Real-time messaging with lawyer
3. Case status tracking
4. Document management
5. Voice call integration
6. Notification system
7. Profile management
8. Audio player for background music

### Lawyer Features
1. Case dashboard with filtering
2. Case acceptance/decline
3. Case management tools
4. Client communication
5. Document upload and annotation
6. Status updates
7. Case transfer requests
8. Schedule management
9. Private notes
10. Audio player for background music

### Admin Features
1. User management
2. Case transfer approval
3. Lawyer verification
4. System monitoring
5. Analytics dashboard

### Audio Player Features
1. Background playback
2. Playlist queue management
3. Shuffle and repeat modes
4. Lock screen controls
5. Notification controls
6. Progress tracking
7. Volume control
8. Playback speed control
9. Offline playback
10. Playlist creation and management

## Technical Requirements

### Authentication
- Email/password login
- Social login (Google, Apple)
- Two-factor authentication
- Password reset
- Session management

### Real-time Features
- WebSocket for messages
- Push notifications
- Live status updates
- Typing indicators
- Online/offline status

### Storage
- Local caching
- Offline mode
- Document storage
- Audio file caching
- Playlist persistence

### Performance
- Lazy loading
- Image optimization
- Audio streaming
- Background tasks
- Memory management

### Security
- End-to-end encryption for messages
- Secure document storage
- Role-based access control
- Data privacy compliance
- Secure audio streaming
