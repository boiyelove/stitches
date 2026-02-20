# Priority 1 Workflows - Critical Features
# Legal Village Platform

**Version:** 1.0  
**Date:** February 1, 2026  
**Status:** Complete Documentation

---

## Workflow 1: Case Closure

### Overview
Case closure is the final stage of the case lifecycle where the legal matter is resolved and the case is archived. This workflow ensures proper documentation, client feedback, and knowledge capture.

---

### Journey 1A: Lawyer-Initiated Case Closure

#### Step 1: Lawyer Determines Case is Ready to Close
1. Lawyer reviews case status
2. Lawyer confirms:
   - Legal matter resolved
   - All documents finalized
   - Client objectives met
   - No pending actions
3. Lawyer opens case detail screen
4. Lawyer taps "Close Case" button

#### Step 2: Case Closure Form
1. Closure form appears with required fields:
   - **Resolution Type** (dropdown):
     - Fully Resolved
     - Partially Resolved
     - Settled
     - Withdrawn
     - Referred to Another Service
     - Other
   - **Resolution Summary** (text area, required):
     - What was achieved
     - Actions taken
     - Final outcome
   - **Client Outcome** (dropdown):
     - Favorable
     - Partially Favorable
     - Unfavorable
     - Neutral
   - **Hours Spent** (number, auto-calculated from time tracking)
   - **Final Documents** (file upload, optional):
     - Settlement agreement
     - Court order
     - Final correspondence
   - **Private Notes** (text area, optional):
     - Lessons learned
     - Challenges faced
     - Recommendations for similar cases
2. Lawyer fills out all required fields
3. Lawyer reviews closure summary
4. Lawyer taps "Submit for Closure"

#### Step 3: Client Notification
1. System sends notification to client:
   - Push notification
   - Email notification
   - In-app notification
2. Notification message:
   - "Your lawyer has requested to close your case"
   - Resolution summary preview
   - "Please review and confirm"
3. Client receives notification
4. Client opens case detail screen
5. Case shows "Pending Closure" status

#### Step 4: Client Review and Confirmation
1. Client sees closure request banner
2. Client taps "Review Closure Request"
3. Closure review screen displays:
   - Resolution type
   - Resolution summary
   - Final documents (if any)
   - Lawyer's assessment
4. Client has three options:
   - **Confirm Closure** (green button)
   - **Request Changes** (yellow button)
   - **Dispute Closure** (red button)

**Option A: Client Confirms Closure**
1. Client taps "Confirm Closure"
2. Confirmation dialog appears:
   - "Are you satisfied with the resolution?"
   - Yes/No toggle
3. Client confirms
4. System proceeds to rating step (see Workflow 3)
5. Case status changes to "Closed"
6. Lawyer receives confirmation notification
7. Case archived after 30 days

**Option B: Client Requests Changes**
1. Client taps "Request Changes"
2. Change request form appears:
   - What needs to be changed?
   - Why is change needed?
   - Additional information
3. Client submits request
4. Lawyer receives notification
5. Lawyer reviews request
6. Lawyer can:
   - Make changes and resubmit closure
   - Discuss with client via message
   - Reopen case if needed
7. Process repeats until agreement reached

**Option C: Client Disputes Closure**
1. Client taps "Dispute Closure"
2. Dispute form appears:
   - Reason for dispute (required)
   - Unresolved issues (required)
   - Desired outcome (required)
3. Client submits dispute
4. Admin receives high-priority notification
5. Admin reviews dispute (see Admin Journey - Dispute Resolution)
6. Admin mediates between client and lawyer
7. Admin determines appropriate action:
   - Case remains open
   - Case transferred to another lawyer
   - Case closed with admin override

#### Step 5: Case Archival
1. Case status: "Closed"
2. Case remains accessible for 30 days
3. After 30 days:
   - Case moved to "Archived" status
   - Still viewable but read-only
   - Documents preserved
   - Communication history preserved
4. Users can:
   - View archived case
   - Download documents
   - Export case history
   - Request case reopening (within 90 days)

---

### Journey 1B: Client-Initiated Case Closure

#### Step 1: Client Requests Closure
1. Client opens case detail screen
2. Client taps menu (three dots)
3. Client selects "Request Case Closure"
4. Closure request form appears:
   - Reason for closure (dropdown):
     - Issue Resolved
     - No Longer Need Help
     - Found Alternative Solution
     - Personal Reasons
     - Other
   - Additional details (text area)
5. Client submits request

#### Step 2: Lawyer Review
1. Lawyer receives notification
2. Lawyer reviews closure request
3. Lawyer has three options:
   - **Approve Closure**
   - **Discuss First**
   - **Recommend Continuation**

**Option A: Approve Closure**
1. Lawyer taps "Approve Closure"
2. Lawyer completes closure form (same as Journey 1A)
3. Case proceeds to closure
4. Client receives confirmation
5. Rating process begins (see Workflow 3)

**Option B: Discuss First**
1. Lawyer taps "Discuss First"
2. Lawyer sends message to client:
   - Acknowledges closure request
   - Requests discussion
   - Suggests call or meeting
3. Client and lawyer communicate
4. After discussion:
   - Proceed with closure, or
   - Client withdraws closure request

**Option C: Recommend Continuation**
1. Lawyer taps "Recommend Continuation"
2. Lawyer provides explanation:
   - Why case should continue
   - Remaining actions needed
   - Potential risks of early closure
3. Client receives recommendation
4. Client can:
   - Accept recommendation (case continues)
   - Insist on closure (proceeds to closure)
   - Request admin review

#### Step 3: Completion
1. Case closed following standard process
2. Both parties notified
3. Case archived after 30 days

---

### Journey 1C: Case Reopening

#### Step 1: Reopening Request
1. User (client or lawyer) opens archived case
2. User taps "Request Reopening"
3. Reopening form appears:
   - Reason for reopening (required)
   - New developments (required)
   - Urgency level
4. User submits request

#### Step 2: Admin Review
1. Admin receives reopening request
2. Admin reviews:
   - Original case details
   - Closure reason
   - Reopening justification
   - Time since closure
3. Admin decides:
   - Approve reopening (same lawyer)
   - Approve with new lawyer
   - Deny and suggest new case
   - Deny (issue already resolved)

#### Step 3: Case Reactivation
1. If approved:
   - Case status changes to "Active"
   - Original lawyer notified (or new lawyer assigned)
   - Client notified
   - Case history preserved
   - New timeline entry added
2. Case proceeds as active case

---

## Workflow 2: Lawyer Credential Verification (Lawyer Experience)

### Overview
This workflow documents the lawyer's experience during the credential verification process, from application submission through approval or rejection.

---

### Journey 2A: Initial Application

#### Step 1: Registration
1. Lawyer opens app
2. Lawyer selects "I want to offer legal help"
3. Registration screen appears
4. Lawyer enters basic information:
   - Full name
   - Email address
   - Phone number
   - Password
   - Confirm password
5. Lawyer taps "Continue"

#### Step 2: Professional Information
1. Professional information form appears:
   - **Bar Association Number** (required)
   - **Jurisdiction(s)** (multi-select):
     - State/Province
     - Federal
     - International
   - **Bar Admission Date** (date picker)
   - **Specializations** (multi-select):
     - Family Law
     - Immigration
     - Housing
     - Employment
     - Criminal Defense
     - Civil Rights
     - Other (specify)
   - **Years of Experience** (number)
   - **Current Practice** (dropdown):
     - Private Practice
     - Corporate
     - Government
     - Non-Profit
     - Retired
     - Other
   - **Languages Spoken** (multi-select)
2. Lawyer fills out all fields
3. Lawyer taps "Continue"

#### Step 3: Document Upload
1. Document upload screen appears
2. Required documents listed:
   - ✓ Bar Certificate (required)
   - ✓ Professional License (required)
   - ✓ Malpractice Insurance (required)
   - ○ Resume/CV (optional)
   - ○ Professional References (optional)
3. For each document:
   - Lawyer taps "Upload [Document Name]"
   - File picker appears
   - Lawyer selects file from:
     - Camera (take photo)
     - Photo library
     - Files app
     - Cloud storage
   - Document preview shows
   - Lawyer confirms upload
4. Upload progress indicator shows
5. Checkmark appears when upload complete
6. Lawyer can:
   - View uploaded document
   - Replace document
   - Remove document

#### Step 4: Professional References
1. References section (optional):
   - Add up to 3 professional references
   - For each reference:
     - Name
     - Title/Position
     - Organization
     - Email
     - Phone
     - Relationship
2. Lawyer adds references
3. Lawyer taps "Continue"

#### Step 5: Pro Bono Commitment
1. Pro bono commitment screen appears:
   - "How many hours per month can you commit?"
   - Slider: 0-40 hours (default: 5)
   - "Which case types are you willing to handle?" (multi-select)
   - "Maximum active cases at once?" (dropdown: 1-10)
   - "Preferred client communication method?"
     - Messaging
     - Phone calls
     - Video calls
     - In-person (if available)
2. Lawyer sets preferences
3. Lawyer taps "Continue"

#### Step 6: Review and Submit
1. Application review screen shows:
   - Personal information summary
   - Professional credentials summary
   - Uploaded documents list
   - References list
   - Pro bono commitment
2. Lawyer reviews all information
3. Lawyer checks boxes:
   - ☐ I certify that all information is accurate
   - ☐ I agree to Terms of Service
   - ☐ I agree to Pro Bono Guidelines
   - ☐ I consent to background check
4. Lawyer taps "Submit Application"
5. Confirmation screen appears:
   - "Application Submitted Successfully"
   - "Application ID: #LV-2026-0123"
   - "Estimated review time: 1-2 business days"
   - "You will receive email updates"
6. Lawyer receives confirmation email

---

### Journey 2B: Waiting Period

#### Step 1: Application Status Tracking
1. Lawyer can log in with credentials
2. Dashboard shows:
   - "Application Status: Under Review"
   - Progress indicator
   - Estimated completion date
   - "What happens next?" information
3. Lawyer receives status updates via:
   - Email notifications
   - In-app notifications

#### Step 2: Additional Information Request
**If admin requests more information:**
1. Lawyer receives notification:
   - "Action Required: Additional Information Needed"
   - Specific items requested
   - Deadline for submission
2. Lawyer opens app
3. Application screen shows:
   - Status: "Information Requested"
   - List of required items with checkboxes
   - Admin's message explaining what's needed
4. Lawyer uploads additional documents:
   - Same upload process as initial application
   - Can add comments/explanations
5. Lawyer submits additional information
6. Status changes to "Under Review"
7. Admin receives notification

---

### Journey 2C: Application Approval

#### Step 1: Approval Notification
1. Admin approves application
2. Lawyer receives multiple notifications:
   - Push notification: "Congratulations! Your application has been approved"
   - Email with welcome message and next steps
   - SMS confirmation
3. Lawyer opens app
4. Welcome screen displays:
   - "Welcome to Legal Village!"
   - Profile completion progress: 60%
   - "Complete your profile to start accepting cases"

#### Step 2: Profile Completion
1. Lawyer completes remaining profile sections:
   - **Profile Photo** (upload professional photo)
   - **Bio** (500 character limit):
     - Background
     - Experience highlights
     - Approach to pro bono work
   - **Education** (add multiple):
     - Law school
     - Degree
     - Graduation year
   - **Notable Cases/Experience** (optional)
   - **Awards/Recognition** (optional)
   - **Publications** (optional)
2. Lawyer sets availability:
   - Weekly schedule (calendar view)
   - Vacation/unavailable dates
   - Response time commitment
3. Lawyer reviews profile preview
4. Lawyer publishes profile

#### Step 3: Onboarding Tutorial
1. Interactive tutorial begins:
   - "Welcome to your dashboard"
   - "How to review case requests"
   - "Communicating with clients"
   - "Managing your cases"
   - "Updating case status"
   - "Using the audio player"
2. Lawyer can:
   - Follow tutorial step-by-step
   - Skip tutorial
   - Revisit later
3. Tutorial completion badge earned

#### Step 4: Ready to Accept Cases
1. Dashboard becomes fully active:
   - "You're ready to help clients!"
   - "Pending case requests: 3"
   - Quick start guide
2. Lawyer can:
   - Review pending case requests
   - Set availability status
   - Explore platform features
3. Lawyer receives first case match notification

---

### Journey 2D: Application Rejection

#### Step 1: Rejection Notification
1. Admin rejects application
2. Lawyer receives notification:
   - Email: "Application Status Update"
   - Push notification
3. Lawyer opens app
4. Status screen displays:
   - "Application Not Approved"
   - Reason for rejection (clear explanation)
   - Specific issues identified
   - Appeal process information

#### Step 2: Understanding Rejection
1. Rejection details screen shows:
   - **Primary Reason** (e.g., "Expired Bar License")
   - **Detailed Explanation**:
     - What was found
     - Why it's an issue
     - What's needed to resolve
   - **Next Steps**:
     - Renew license and reapply
     - Provide additional documentation
     - Contact support for clarification
   - **Appeal Option** (if applicable)

#### Step 3: Reapplication Process
**Option A: Resolve Issues and Reapply**
1. Lawyer addresses rejection reasons:
   - Renews expired credentials
   - Obtains missing documents
   - Corrects information
2. Lawyer taps "Reapply"
3. Previous application data pre-filled
4. Lawyer updates corrected information
5. Lawyer uploads new/updated documents
6. Lawyer adds explanation of changes
7. Lawyer submits reapplication
8. Admin reviews with priority
9. Lawyer receives decision

**Option B: Appeal Decision**
1. Lawyer taps "Appeal Decision"
2. Appeal form appears:
   - Reason for appeal (required)
   - Supporting evidence (upload)
   - Additional context
3. Lawyer submits appeal
4. Senior admin reviews appeal
5. Decision made within 5 business days
6. Lawyer notified of final decision

**Option C: Contact Support**
1. Lawyer taps "Contact Support"
2. Support ticket created
3. Lawyer explains situation
4. Support team responds within 24 hours
5. Support provides guidance
6. Lawyer can reapply with support assistance

---

### Journey 2E: Credential Renewal

#### Step 1: Expiration Warning
1. System monitors credential expiration dates
2. 60 days before expiration:
   - Lawyer receives first reminder
   - Email and in-app notification
   - "Your bar license expires on [date]"
3. 30 days before expiration:
   - Second reminder sent
   - More urgent tone
4. 7 days before expiration:
   - Final warning
   - "Action required immediately"

#### Step 2: Credential Update
1. Lawyer opens app
2. Banner displays: "Update Required"
3. Lawyer taps banner
4. Credential update screen appears:
   - Current credentials listed
   - Expiration dates highlighted
   - "Upload Updated Documents" button
5. Lawyer uploads renewed credentials:
   - New bar certificate
   - Updated license
   - Current malpractice insurance
6. Lawyer submits updates
7. Admin reviews (expedited process)
8. Lawyer notified of approval

#### Step 3: Account Suspension (If Not Updated)
1. If credentials expire without update:
   - Account automatically suspended
   - Cannot accept new cases
   - Active cases remain accessible
   - Lawyer receives urgent notification
2. Lawyer must update credentials to reactivate
3. Once updated and approved:
   - Account reactivated
   - Can accept new cases again

---

## Workflow 3: Rating and Review System

### Overview
The rating and review system allows clients to provide feedback on their lawyer's service, helping maintain quality and assist future clients in lawyer selection.

---

### Journey 3A: Client Rates Lawyer

#### Step 1: Rating Prompt
1. Case closure confirmed
2. Client sees "Rate Your Experience" screen
3. Screen displays:
   - Lawyer's name and photo
   - Case title
   - "How was your experience?"
4. Client can:
   - Rate now
   - Rate later
   - Skip (not recommended)

#### Step 2: Star Rating
1. Rating screen appears with categories:
   - **Overall Experience** (1-5 stars, required)
   - **Communication** (1-5 stars, required)
     - "How well did your lawyer communicate?"
   - **Expertise** (1-5 stars, required)
     - "How knowledgeable was your lawyer?"
   - **Responsiveness** (1-5 stars, required)
     - "How quickly did your lawyer respond?"
   - **Professionalism** (1-5 stars, required)
     - "How professional was your lawyer?"
2. Client taps stars to rate each category
3. Average automatically calculated
4. Visual feedback shows rating selection

#### Step 3: Written Review
1. Review text area appears:
   - "Share your experience (optional)"
   - Character limit: 500
   - Placeholder: "What did you appreciate most? What could be improved?"
2. Client writes review (optional)
3. Guidelines displayed:
   - Be respectful
   - Be specific
   - Focus on service quality
   - No personal attacks
   - No private information

#### Step 4: Review Preferences
1. Client selects preferences:
   - ☐ Make review public (visible to other clients)
   - ☐ Share review anonymously
   - ☐ Allow lawyer to respond
   - ☐ Share with platform administrators only
2. Default: Public, non-anonymous, lawyer can respond

#### Step 5: Submit Rating
1. Client reviews rating summary:
   - Star ratings displayed
   - Written review preview
   - Privacy settings
2. Client taps "Submit Rating"
3. Confirmation message:
   - "Thank you for your feedback!"
   - "Your rating helps improve our service"
4. Rating submitted to system

#### Step 6: Post-Submission
1. Client can:
   - View submitted rating
   - Edit rating (within 7 days)
   - Delete rating (within 7 days)
2. After 7 days:
   - Rating becomes permanent
   - Can only be removed by admin (if inappropriate)

---

### Journey 3B: Lawyer Receives Rating

#### Step 1: Rating Notification
1. Client submits rating
2. Lawyer receives notification:
   - "You received a new rating"
   - Overall star rating shown
   - Case reference
3. Lawyer opens notification
4. Rating detail screen displays

#### Step 2: Viewing Rating Details
1. Rating screen shows:
   - Overall rating: 4.5/5 stars
   - Category breakdown:
     - Communication: 5/5
     - Expertise: 4/5
     - Responsiveness: 5/5
     - Professionalism: 4/5
   - Written review (if provided)
   - Client name (or "Anonymous")
   - Date submitted
2. Lawyer can:
   - Read full review
   - View rating in context of all ratings
   - Respond to review (if allowed)

#### Step 3: Responding to Review
**If client allowed responses:**
1. Lawyer taps "Respond to Review"
2. Response form appears:
   - Character limit: 300
   - Guidelines:
     - Thank the client
     - Address concerns professionally
     - No defensive language
     - No personal information
3. Lawyer writes response
4. Lawyer previews response
5. Lawyer submits response
6. Client receives notification of response
7. Response appears below review

#### Step 4: Rating Analytics
1. Lawyer views rating dashboard:
   - Overall average rating
   - Total number of ratings
   - Rating distribution (5-star, 4-star, etc.)
   - Category averages
   - Rating trend over time (graph)
   - Recent ratings list
2. Lawyer can:
   - Filter by date range
   - View specific case ratings
   - Export rating data
   - See comparison to platform average

#### Step 5: Addressing Low Ratings
**If rating is below 3 stars:**
1. Admin receives automatic notification
2. Admin reviews case and rating
3. Admin may:
   - Contact lawyer for explanation
   - Contact client for details
   - Provide coaching to lawyer
   - Monitor future performance
4. Lawyer receives improvement suggestions
5. Lawyer can request rating review (if inappropriate)

---

### Journey 3C: Rating Display and Impact

#### Step 1: Lawyer Profile Display
1. Lawyer profile shows:
   - Overall rating (e.g., 4.7/5)
   - Total number of ratings (e.g., "Based on 23 reviews")
   - Star distribution chart
   - Recent reviews (3 most recent)
   - "See all reviews" link
2. Visible to:
   - Potential clients (limited view)
   - Admins (full view)
   - Other lawyers (aggregate only)

#### Step 2: Case Assignment Impact
1. Rating affects case matching algorithm:
   - Higher-rated lawyers prioritized
   - Consistent high ratings = more case offers
   - Low ratings = fewer case offers
   - Very low ratings = account review
2. Algorithm considers:
   - Overall rating (weight: 40%)
   - Number of ratings (weight: 20%)
   - Recent rating trend (weight: 20%)
   - Category-specific ratings (weight: 20%)

#### Step 3: Recognition and Incentives
**High-Performing Lawyers:**
1. Lawyers with 4.5+ average (minimum 10 ratings):
   - "Top Rated" badge on profile
   - Featured in lawyer directory
   - Priority case matching
   - Recognition in monthly newsletter
2. Lawyers with 4.8+ average (minimum 25 ratings):
   - "Exceptional Service" badge
   - Highlighted to new clients
   - Invited to mentor new lawyers
   - Annual recognition award

**Improvement Needed:**
1. Lawyers with <3.5 average (minimum 5 ratings):
   - Performance review triggered
   - Coaching offered
   - Improvement plan required
   - Monitored for 90 days
2. Lawyers with <3.0 average (minimum 10 ratings):
   - Account suspended pending review
   - Required training
   - Probationary period
   - May be removed from platform

---

### Journey 3D: Rating Moderation

#### Step 1: Flagging Inappropriate Reviews
1. Lawyer can flag review as inappropriate:
   - Taps "Flag Review"
   - Selects reason:
     - Contains personal information
     - Abusive or offensive language
     - False or misleading
     - Violates guidelines
     - Other (specify)
   - Provides explanation
   - Submits flag
2. Admin receives flag notification

#### Step 2: Admin Review
1. Admin reviews flagged rating:
   - Reads original review
   - Reads flag reason
   - Reviews case history
   - Checks for guideline violations
2. Admin decides:
   - Keep review (no violation)
   - Edit review (remove specific content)
   - Remove review (clear violation)
   - Contact client for clarification
3. Admin takes action
4. Both parties notified of decision

#### Step 3: Appeal Process
1. If lawyer disagrees with decision:
   - Lawyer can appeal
   - Provides additional context
   - Senior admin reviews
   - Final decision made
2. Decision is binding

---

### Journey 3E: Client Views Lawyer Ratings

#### Step 1: Browsing Lawyers
1. Client needs to select lawyer (if applicable)
2. Lawyer directory displays:
   - List of available lawyers
   - Each card shows:
     - Name and photo
     - Specialization
     - Overall rating (stars)
     - Number of reviews
     - "View Profile" button
3. Client can sort by:
   - Highest rated
   - Most reviews
   - Specialization match
   - Availability

#### Step 2: Viewing Lawyer Profile
1. Client taps lawyer profile
2. Profile displays:
   - Overall rating (large, prominent)
   - Rating breakdown by category
   - Total reviews count
   - Recent reviews section
3. Client reads reviews:
   - Most helpful reviews shown first
   - Can filter by rating (5-star, 4-star, etc.)
   - Can sort by date (newest/oldest)
   - Can see lawyer responses

#### Step 3: Making Decision
1. Client uses ratings to:
   - Assess lawyer quality
   - Compare lawyers
   - Read about others' experiences
   - Make informed choice
2. Ratings influence:
   - Lawyer selection
   - Trust in platform
   - Expectations for service

---

## Technical Requirements

### Case Closure
- **Database**: Case status field, closure metadata
- **Notifications**: Push, email, in-app
- **Storage**: Archive system for closed cases
- **API Endpoints**:
  - POST /api/cases/:id/close
  - POST /api/cases/:id/confirm-closure
  - POST /api/cases/:id/reopen
  - GET /api/cases/archived

### Credential Verification
- **Database**: Lawyer credentials table, verification status
- **File Storage**: Document uploads (encrypted)
- **Integration**: Bar association API (if available)
- **API Endpoints**:
  - POST /api/lawyers/apply
  - PUT /api/lawyers/:id/credentials
  - POST /api/admin/lawyers/:id/verify
  - POST /api/admin/lawyers/:id/reject

### Rating System
- **Database**: Ratings table, reviews table
- **Analytics**: Rating aggregation, trend analysis
- **Moderation**: Flag system, admin review queue
- **API Endpoints**:
  - POST /api/cases/:id/rate
  - GET /api/lawyers/:id/ratings
  - POST /api/ratings/:id/respond
  - POST /api/ratings/:id/flag
  - PUT /api/ratings/:id/moderate

---

## Success Metrics

### Case Closure
- Average time to closure: <30 days
- Client confirmation rate: >90%
- Dispute rate: <5%
- Reopening rate: <10%

### Credential Verification
- Average verification time: <24 hours
- Approval rate: >80%
- Reapplication success rate: >70%
- Credential expiration incidents: <2%

### Rating System
- Rating submission rate: >75%
- Average rating: >4.0/5
- Review response rate: >60%
- Flagged review rate: <3%

---

**Document Status:** Complete  
**Last Updated:** February 1, 2026  
**Next Review:** February 15, 2026
