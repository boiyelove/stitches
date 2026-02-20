# Product Requirements Document (PRD)
# Tweet Pro - Twitter/X Scheduling Application

**Version:** 1.0  
**Last Updated:** February 1, 2026  
**Document Owner:** Product Team  
**Status:** Active Development

---

## Executive Summary

Tweet Pro is a mobile-first Twitter/X scheduling application that enables users to plan, schedule, and manage their tweets efficiently. Built with Flutter for cross-platform compatibility and Django for backend services, the application provides a seamless experience for content creators, social media managers, and businesses to maintain consistent Twitter presence.

### Key Value Propositions
- Schedule tweets in advance for optimal posting times
- Manage multiple Twitter accounts from one interface
- Track tweet performance with built-in analytics
- Work offline with automatic sync when connection restored
- Save drafts and refine content before posting

---

## 1. Product Overview

### 1.1 Product Vision
To become the go-to mobile solution for Twitter content scheduling, empowering users to maintain consistent social media presence without constant manual intervention.

### 1.2 Target Audience

**Primary Users:**
- Social Media Managers (25-45 years old)
- Content Creators & Influencers (18-35 years old)
- Small Business Owners (30-55 years old)
- Marketing Professionals (28-40 years old)

**User Personas:**

**Persona 1: Sarah - Social Media Manager**
- Age: 28
- Location: New York, USA
- Manages 5+ client accounts
- Needs: Bulk scheduling, multi-account support, analytics
- Pain Points: Switching between accounts, tracking performance
- Daily Usage: 5+ sessions, 15-20 tweets scheduled
- Critical Features: Multi-account, bulk scheduling, analytics, content calendar

**Persona 2: Mike - Content Creator**
- Age: 24
- Location: Los Angeles, USA
- Posts 3-5 times daily
- Needs: Quick scheduling, draft management, consistency
- Pain Points: Remembering to post, maintaining schedule
- Daily Usage: 3-4 sessions, 5-8 tweets scheduled
- Critical Features: Draft management, thread support, notifications

**Persona 3: Lisa - Small Business Owner**
- Age: 42
- Location: Austin, USA
- Limited social media time
- Needs: Simple scheduling, reliable posting
- Pain Points: Time management, technical complexity
- Daily Usage: 1-2 sessions, 2-3 tweets scheduled
- Critical Features: Simple scheduling, notifications, reliability

**Persona 4: Uzor - Marketing Professional** ⭐ PRIMARY PERSONA
- Age: 32
- Location: Lagos, Nigeria
- Role: Digital Marketing Manager at Tech Startup
- Tech Savvy: High
- Twitter Usage: Professional brand building, thought leadership
- Accounts Managed: 2 (personal + company)
- Daily Usage: 3+ sessions, 3-5 tweets scheduled

**Goals:**
- Build personal brand as industry expert
- Maintain consistent company presence
- Track engagement for ROI reporting
- Work efficiently across time zones
- Schedule week's content in < 10 minutes

**Pain Points:**
- Inconsistent posting due to busy schedule
- Difficulty tracking what performs best (needs ROI metrics)
- Managing multiple accounts is tedious (buried in settings)
- Needs to post during optimal times (different time zones)
- Limited time for social media management
- Unreliable internet connectivity (needs offline capability)
- Lost drafts due to app crashes
- Can't prove social media value to manager

**Must-Have Features (P0):**
1. Quick scheduling (< 30 seconds per tweet)
2. Multi-account switching (< 3 seconds)
3. Analytics with ROI metrics (engagement rate, export)
4. Offline capability with queue visibility
5. Draft auto-save and recovery
6. Prominent account indicator
7. Quick schedule presets

**Nice-to-Have Features (P1-P2):**
1. Best time to post suggestions (AI-powered)
2. Content performance insights
3. Timezone management
4. Bulk scheduling
5. Team collaboration

### 1.3 Success Metrics

**Primary KPIs (Uzor-Focused):**
- Daily Active Users (DAU): Target 10,000 in 6 months
- Tweet Scheduling Rate: 80% of users schedule at least 3 tweets/week
- User Retention: 70% 30-day retention rate (Uzor persona)
- Multi-Account Adoption: 60% of users manage 2+ accounts
- Offline Usage: 30% of sessions use offline queue
- Quick Schedule Adoption: 70% use quick schedule presets

**Secondary KPIs:**
- Average tweets scheduled per user: 15/month
- Draft-to-publish conversion: 70%
- Analytics engagement: 50% of users check analytics weekly
- Account switch frequency: 2-3 times per day (multi-account users)
- Time to schedule tweet: < 30 seconds (target)
- Draft loss rate: 0% (zero tolerance)

**Persona-Specific Metrics:**

**Uzor (Primary):**
- Daily active sessions: 3+ (morning, midday, evening)
- Tweets scheduled per day: 3-5
- Account switches per day: 2-3
- Analytics checks per week: 3+
- Offline usage: 20% of sessions
- Time to schedule: < 30 seconds
- User satisfaction: 4.5/5
- NPS Score: 50+

**Sarah (Social Media Manager):**
- Accounts managed: 5+
- Bulk scheduling usage: 80%
- Analytics export: 3+ times/week

**Mike (Content Creator):**
- Thread creation: 2+ per week
- Draft usage: Daily
- Notification engagement: 90%

**Lisa (Small Business Owner):**
- Scheduling consistency: 90%
- Feature adoption: 60%
- Support tickets: < 1 per month

---

## 2. Features & Requirements

### 2.1 Core Features (MVP - P0)

**Priority Legend:**
- P0: Launch Blockers (Must have for Uzor)
- P1: Post-Launch Priority (High value for Uzor)
- P2: Future Enhancements (Nice to have)
- P3: Long-term Roadmap

---

#### 2.1.1 Authentication & Onboarding

**Feature:** Twitter OAuth Integration + Demo Mode
- **Priority:** P0 (Critical)
- **Primary Persona:** All (Uzor, Sarah, Mike, Lisa)
- **User Story:** As Uzor, I want to sign in quickly with Twitter or demo mode so I can start scheduling immediately without delays.

**Requirements:**
- OAuth 1.0a authentication flow
- Secure token storage (encrypted)
- One-click demo mode for testing
- Auto-login for returning users
- Session management with refresh
- Multi-account onboarding flow

**Acceptance Criteria:**
- [ ] User can authenticate via Twitter OAuth in < 30 seconds
- [ ] User can skip login with one-click demo mode
- [ ] Tokens stored securely in device keychain
- [ ] Session persists across app restarts (30 days)
- [ ] Logout clears all stored credentials
- [ ] Onboarding prompts for second account (Uzor needs 2 accounts)

**Technical Specs:**
- Use `twitter_login` package for OAuth
- Store tokens in `flutter_secure_storage`
- Backend validates tokens on each API call
- Session timeout: 30 days
- Demo credentials: Pre-configured mock account

**Uzor-Specific Requirements:**
- ✅ Demo mode for quick testing
- ✅ Multi-account onboarding
- ⚠️ Need: Onboarding tutorial for account switching

---

#### 2.1.2 Tweet Scheduling with Quick Presets ⭐ ENHANCED

**Feature:** Create and Schedule Tweets with Quick Actions
- **Priority:** P0 (Critical)
- **Primary Persona:** Uzor (needs < 30 second scheduling)
- **User Story:** As Uzor, I want to schedule tweets in < 5 taps using quick presets so I can work efficiently during my busy day.

**Requirements:**
- Text input with 280 character limit
- Real-time character counter
- **Quick Schedule Presets** (Today 2PM, Tomorrow 9AM, Next Monday 10AM) ⭐ NEW
- Custom preset creation and saving ⭐ NEW
- Date/time picker for custom scheduling
- Image attachment support (up to 4 images)
- Immediate posting option
- Schedule validation (future dates only)
- Account indicator in composer ⭐ NEW

**Acceptance Criteria:**
- [ ] Character counter updates in real-time
- [ ] Counter turns red when exceeding 280 characters
- [ ] Quick presets visible and one-tap ⭐ NEW
- [ ] User can save custom presets ⭐ NEW
- [ ] Date picker shows only future dates
- [ ] Time picker shows 24-hour format
- [ ] Images can be selected from gallery
- [ ] Post button disabled for invalid input
- [ ] Success/error feedback shown
- [ ] Active account clearly visible ⭐ NEW
- [ ] Total time to schedule: < 30 seconds ⭐ NEW

**Technical Specs:**
- Use `image_picker` for image selection
- Validate content before API call
- Store scheduled tweets in backend database
- Store presets in Hive local storage ⭐ NEW
- Celery task for scheduled posting
- Retry logic for failed posts

**UI/UX:**
- Floating action button for quick access
- Full-screen composer
- Quick preset buttons at top ⭐ NEW
- Preview of selected images
- Clear visual feedback for character limit
- Account badge in header ⭐ NEW

**Uzor Success Metrics:**
- Time to schedule: < 30 seconds ✅
- Taps to schedule: < 5 ✅
- Quick preset usage: 70%+ ⭐ NEW
- User satisfaction: 4.5/5

---

#### 2.1.3 Dashboard with Prominent Account Indicator ⭐ ENHANCED

**Feature:** View Scheduled Tweets with Account Context
- **Priority:** P0 (Critical)
- **Primary Persona:** Uzor (manages 2 accounts, needs clarity)
- **User Story:** As Uzor, I want to always see which account I'm viewing so I never post to the wrong account.

**Requirements:**
- List view of scheduled tweets
- Chronological ordering
- Tweet preview (content, time, account)
- Pull-to-refresh functionality
- Empty state for no tweets
- Filter by account
- **Prominent account indicator in top bar** ⭐ NEW
- **Account avatar and name always visible** ⭐ NEW
- **Color coding per account** ⭐ NEW
- **Quick account switcher in top bar** ⭐ NEW

**Acceptance Criteria:**
- [ ] Tweets load on screen open
- [ ] Pull-to-refresh updates list
- [ ] Empty state shows helpful message
- [ ] Each tweet shows content preview
- [ ] Scheduled time displayed clearly
- [ ] Account indicator visible in header ⭐ NEW
- [ ] Account switcher accessible in < 2 taps ⭐ NEW
- [ ] Color coding distinguishes accounts ⭐ NEW
- [ ] Active account persists across sessions ⭐ NEW

**Technical Specs:**
- Fetch tweets from `/api/tweets?status=scheduled`
- Cache results for offline viewing
- Riverpod for state management
- AsyncValue for loading states
- Active account stored in Hive ⭐ NEW
- Account colors generated from username hash ⭐ NEW

**UI/UX:**
- Account badge in top bar (avatar + name) ⭐ NEW
- Tap badge to open account switcher ⭐ NEW
- Swipe gesture for quick switch ⭐ NEW
- Visual feedback on switch ⭐ NEW

**Uzor Success Metrics:**
- Account switch time: < 3 seconds ✅
- Wrong account posts: 0% ✅
- Account awareness: 100% ⭐ NEW

---

#### 2.1.4 Draft Management with Auto-Recovery ⭐ ENHANCED

**Feature:** Save and Manage Drafts with Zero Data Loss
- **Priority:** P0 (Critical)
- **Primary Persona:** Uzor (interrupted frequently, needs reliability)
- **User Story:** As Uzor, I want drafts to auto-save and recover after crashes so I never lose content when interrupted.

**Requirements:**
- Auto-save drafts locally every 10 seconds ⭐ UPDATED (was 30s)
- Manual save option
- Draft list view
- Edit draft functionality
- Delete draft option
- Draft-to-scheduled conversion
- **Crash recovery with notification** ⭐ NEW
- **Draft sync across devices** ⭐ NEW (future)
- **Draft version history** ⭐ NEW (future)

**Acceptance Criteria:**
- [ ] Drafts auto-save every 10 seconds ⭐ UPDATED
- [ ] Drafts persist across app restarts
- [ ] User can edit existing drafts
- [ ] User can delete drafts
- [ ] User can schedule drafts
- [ ] Draft count visible in tab
- [ ] Crash recovery shows notification ⭐ NEW
- [ ] Recovery notification shows draft count ⭐ NEW
- [ ] Zero draft losses ⭐ NEW

**Technical Specs:**
- Store drafts in Hive local database
- Auto-save with debouncing (10 second delay)
- Sync drafts to backend (optional)
- Draft model with Hive adapter
- Recovery check on app start ⭐ NEW
- Draft backup before risky operations ⭐ NEW

**Uzor Success Metrics:**
- Draft loss rate: 0% ✅
- Auto-save reliability: 100% ✅
- Recovery success rate: 100% ⭐ NEW
- User confidence: High ⭐ NEW

---

#### 2.1.5 Analytics Dashboard with ROI Metrics ⭐ ENHANCED

**Feature:** Tweet Performance Metrics with Business Value
- **Priority:** P0 (Critical) ⭐ PROMOTED (was P1)
- **Primary Persona:** Uzor (needs to report to manager)
- **User Story:** As Uzor, I want to see engagement rates and export analytics so I can prove social media ROI to my manager.

**Requirements:**
- Overview metrics (impressions, engagements, likes, retweets)
- **Engagement rate calculation** ⭐ NEW
- **Week-over-week comparison** ⭐ NEW
- **Export as image/PDF** ⭐ NEW
- Performance trends
- Top performing tweets
- Date range filtering
- Account-specific analytics
- **Best performing content insights** ⭐ NEW
- **Optimal posting time analysis** ⭐ NEW

**Acceptance Criteria:**
- [ ] Metrics load within 2 seconds
- [ ] Data updates on pull-to-refresh
- [ ] Charts display correctly
- [ ] Top tweets ranked by engagement
- [ ] Date filter works correctly
- [ ] Empty state for no data
- [ ] Engagement rate displayed prominently ⭐ NEW
- [ ] Week-over-week % change shown ⭐ NEW
- [ ] Export button generates shareable image ⭐ NEW
- [ ] Insights panel shows actionable recommendations ⭐ NEW

**Technical Specs:**
- Fetch from `/api/analytics`
- Mock data fallback for demo
- Use `fl_chart` for visualizations
- Cache analytics for 1 hour
- Calculate engagement rate: (engagements / impressions) * 100 ⭐ NEW
- Generate export image with `screenshot` package ⭐ NEW
- Store historical data for trends ⭐ NEW

**Analytics Formulas:** ⭐ NEW
```
Engagement Rate = (Likes + Retweets + Replies) / Impressions * 100
Growth Rate = (Current Week - Last Week) / Last Week * 100
Best Time = Hour with highest avg engagement
```

**Uzor Success Metrics:**
- Time to get insights: < 2 minutes ✅
- Export success rate: 100% ⭐ NEW
- Manager satisfaction: High ⭐ NEW
- Actionable insights per view: 3+ ⭐ NEW

---

#### 2.1.6 Multiple Account Management with Quick Switcher ⭐ ENHANCED

**Feature:** Manage Multiple Twitter Accounts with Instant Switching
- **Priority:** P0 (Critical)
- **Primary Persona:** Uzor, Sarah (manage 2+ accounts)
- **User Story:** As Uzor, I want to switch between my personal and company accounts in < 3 seconds so I can work efficiently.

**Requirements:**
- Add multiple accounts
- **Quick account switcher in top bar** ⭐ NEW
- **Swipe gesture to switch** ⭐ NEW
- Switch between accounts
- Account-specific content filtering
- Visual account indicators
- Active account selection
- **Account color coding** ⭐ NEW
- **Last used account memory** ⭐ NEW

**Acceptance Criteria:**
- [ ] User can add multiple accounts
- [ ] User can switch active account in < 3 seconds ⭐ NEW
- [ ] Account switcher in top bar (always accessible) ⭐ NEW
- [ ] Swipe left/right to switch accounts ⭐ NEW
- [ ] Dashboard filters by active account
- [ ] Account indicator visible everywhere
- [ ] Each account has unique credentials
- [ ] Account color coding consistent ⭐ NEW
- [ ] Remembers last used account ⭐ NEW

**Technical Specs:**
- Store multiple OAuth tokens
- Backend associates tweets with accounts
- Active account stored in Riverpod state
- Account switching updates all views
- Account colors generated from hash ⭐ NEW
- Persist active account in Hive ⭐ NEW

**UI/UX:** ⭐ NEW
- Top bar: [Avatar] @username ▼
- Tap to open account list
- Swipe avatar left/right to switch
- Visual feedback on switch (animation)
- Account badge on all tweets

**Uzor Success Metrics:**
- Account switch time: < 3 seconds ✅
- Wrong account posts: 0% ✅
- Switch frequency: 2-3 times/day ⭐ NEW
- User confidence: High ⭐ NEW

---

#### 2.1.7 Offline Support with Queue Visibility ⭐ ENHANCED

**Feature:** Offline Queue & Sync with Status Indicators
- **Priority:** P0 (Critical) ⭐ PROMOTED (was P1)
- **Primary Persona:** Uzor (unreliable internet in Lagos)
- **User Story:** As Uzor, I want to schedule tweets offline and see queue status so I can work anywhere without worrying about connectivity.

**Requirements:**
- Queue tweets when offline
- Auto-sync when connection restored
- **Offline indicator in top bar** ⭐ NEW
- **Queue status badge with count** ⭐ NEW
- **Manual sync button** ⭐ NEW
- **Sync progress indicator** ⭐ NEW
- Queue status visibility
- Failed tweet handling
- Retry mechanism

**Acceptance Criteria:**
- [ ] Tweets queue when offline
- [ ] Sync happens automatically when online
- [ ] Offline indicator visible in top bar ⭐ NEW
- [ ] Queue badge shows pending count ⭐ NEW
- [ ] User can manually trigger sync ⭐ NEW
- [ ] Sync progress shown (X of Y synced) ⭐ NEW
- [ ] Failed tweets stay in queue with error
- [ ] Success notification after sync
- [ ] Queue persists across app restarts

**Technical Specs:**
- Use `connectivity_plus` for detection
- Store queue in Hive
- Listen to connectivity changes
- Retry failed syncs with exponential backoff ⭐ NEW
- Queue model with Hive adapter
- Sync status provider ⭐ NEW

**UI/UX:** ⭐ NEW
- Top bar: [Offline icon] Queue: 3
- Tap to view queue details
- Manual sync button in queue view
- Progress bar during sync
- Success/failure notifications

**Uzor Success Metrics:**
- Offline success rate: 95%+ ✅
- Sync time: < 30 seconds ✅
- Queue visibility: 100% ⭐ NEW
- User confidence: High ✅
- Zero lost tweets ⭐ NEW

#### 2.1.1 Authentication & Onboarding

**Feature:** Twitter OAuth Integration
- **Priority:** P0 (Critical)
- **User Story:** As a user, I want to sign in with my Twitter account so that I can start scheduling tweets immediately.

**Requirements:**
- OAuth 1.0a authentication flow
- Secure token storage (encrypted)
- Demo mode for testing without OAuth
- Auto-login for returning users
- Session management with refresh

**Acceptance Criteria:**
- [ ] User can authenticate via Twitter OAuth
- [ ] User can skip login with demo mode
- [ ] Tokens stored securely in device keychain
- [ ] Session persists across app restarts
- [ ] Logout clears all stored credentials

**Technical Specs:**
- Use `twitter_login` package for OAuth
- Store tokens in `flutter_secure_storage`
- Backend validates tokens on each API call
- Session timeout: 30 days

---

#### 2.1.2 Tweet Scheduling

**Feature:** Create and Schedule Tweets
- **Priority:** P0 (Critical)
- **User Story:** As a user, I want to compose and schedule tweets for future posting so that I can maintain consistent presence.

**Requirements:**
- Text input with 280 character limit
- Real-time character counter
- Date/time picker for scheduling
- Image attachment support (up to 4 images)
- Immediate posting option
- Schedule validation (future dates only)

**Acceptance Criteria:**
- [ ] Character counter updates in real-time
- [ ] Counter turns red when exceeding 280 characters
- [ ] Date picker shows only future dates
- [ ] Time picker shows 24-hour format
- [ ] Images can be selected from gallery
- [ ] Post button disabled for invalid input
- [ ] Success/error feedback shown

**Technical Specs:**
- Use `image_picker` for image selection
- Validate content before API call
- Store scheduled tweets in backend database
- Celery task for scheduled posting
- Retry logic for failed posts

**UI/UX:**
- Floating action button for quick access
- Full-screen composer
- Preview of selected images
- Clear visual feedback for character limit

---

---

### 2.2 Post-Launch Features (P1)

#### 2.2.1 Optimal Posting Time Suggestions ⭐ NEW

**Feature:** AI-Powered Best Time to Post Recommendations
- **Priority:** P1 (High Value)
- **Primary Persona:** Uzor (works across time zones)
- **User Story:** As Uzor, I want to know the best times to post so I can maximize engagement without manual analysis.

**Requirements:**
- Analyze historical engagement by hour/day
- Calculate optimal posting times per account
- Show recommendations in composer
- One-tap scheduling to optimal time
- Timezone-aware suggestions
- Weekly pattern analysis

**Acceptance Criteria:**
- [ ] Recommendations based on 30+ days of data
- [ ] Shows top 3 optimal times
- [ ] One-tap to schedule at recommended time
- [ ] Updates weekly with new data
- [ ] Timezone conversion handled automatically
- [ ] Fallback to industry benchmarks for new accounts

**Technical Specs:**
- Backend analyzes engagement by hour
- Algorithm: Weighted average of engagement rate by time slot
- Store recommendations in cache (7 day TTL)
- Use timezone from account settings
- Minimum 30 tweets for personalized recommendations

**UI/UX:**
- Badge in composer: "Best time: 2PM today"
- Tap to auto-fill schedule time
- Info icon explains calculation
- Show confidence level (High/Medium/Low)

**Uzor Success Metrics:**
- Recommendation accuracy: 80%+
- Adoption rate: 60%+
- Engagement lift: 15%+

---

#### 2.2.2 Thread Support ⭐ ENHANCED

**Feature:** Create and Schedule Tweet Threads
- **Priority:** P1 (High Value)
- **Primary Persona:** Mike, Uzor (long-form content)
- **User Story:** As Uzor, I want to create threads for thought leadership so I can share detailed insights.

**Requirements:**
- Add multiple tweets to thread
- Reorder tweets with drag-and-drop
- Character count per tweet
- Preview entire thread
- Schedule entire thread at once
- Thread numbering (1/5, 2/5, etc.)

**Acceptance Criteria:**
- [ ] User can add up to 25 tweets per thread
- [ ] Drag-and-drop reordering works smoothly
- [ ] Each tweet shows individual character count
- [ ] Preview shows thread as it will appear
- [ ] All tweets schedule with same timestamp
- [ ] Thread posts in correct order

**Technical Specs:**
- Thread model with ordered tweet list
- Backend posts tweets sequentially
- 5 second delay between thread tweets
- Store thread as single entity
- Retry logic for failed thread tweets

**Uzor Success Metrics:**
- Thread creation rate: 2+ per week
- Thread completion rate: 90%+
- Engagement vs single tweets: 2x+

---

#### 2.2.3 Content Calendar View ⭐ NEW

**Feature:** Visual Calendar with Drag-and-Drop Scheduling
- **Priority:** P1 (High Value)
- **Primary Persona:** Sarah, Uzor (visual planning)
- **User Story:** As Uzor, I want to see my week's schedule at a glance so I can plan content strategically.

**Requirements:**
- Month/week/day calendar views
- Drag-and-drop rescheduling
- Color-coded by account
- Density indicators (tweets per day)
- Quick add from calendar
- Gap detection (days without posts)

**Acceptance Criteria:**
- [ ] Calendar loads within 2 seconds
- [ ] Drag-and-drop updates schedule
- [ ] Color coding matches account colors
- [ ] Shows tweet count per day
- [ ] Highlights gaps in schedule
- [ ] Tap day to add new tweet

**Technical Specs:**
- Use `table_calendar` package
- Cache calendar data locally
- Optimistic updates for drag-and-drop
- Sync changes to backend
- Conflict detection for same-time posts

**Uzor Success Metrics:**
- Calendar usage: 3+ times per week
- Rescheduling via drag-and-drop: 40%+
- Planning efficiency: 50% faster

---

#### 2.2.4 Bulk Scheduling ⭐ ENHANCED

**Feature:** Schedule Multiple Tweets at Once
- **Priority:** P1 (High Value)
- **Primary Persona:** Sarah (manages 5+ accounts)
- **User Story:** As Sarah, I want to schedule a week's content in one session so I can batch my work efficiently.

**Requirements:**
- CSV import for bulk tweets
- Template-based scheduling
- Time slot distribution (spread tweets evenly)
- Bulk edit capabilities
- Preview before scheduling
- Validation and error handling

**Acceptance Criteria:**
- [ ] User can import CSV with tweets
- [ ] CSV format: content, date, time, account
- [ ] Validation shows errors before import
- [ ] User can preview all tweets
- [ ] Bulk edit applies to selected tweets
- [ ] Schedule up to 100 tweets at once

**Technical Specs:**
- CSV parser with validation
- Batch API endpoint for efficiency
- Transaction handling (all or nothing)
- Progress indicator for large batches
- Error report for failed tweets

**Sarah Success Metrics:**
- Bulk scheduling usage: 80%+
- Time saved: 60%+
- Error rate: < 5%

---

#### 2.2.5 Media Library ⭐ NEW

**Feature:** Reusable Image Library
- **Priority:** P1 (Medium Value)
- **Primary Persona:** Mike, Sarah (frequent image use)
- **User Story:** As Mike, I want to save frequently used images so I don't have to re-upload them every time.

**Requirements:**
- Upload and store images
- Tag and categorize images
- Search by tag or filename
- Quick insert into tweets
- Image editing (crop, filter)
- Storage limit per user (100MB)

**Acceptance Criteria:**
- [ ] User can upload images to library
- [ ] Images persist across sessions
- [ ] Search finds images by tag/name
- [ ] One-tap insert into composer
- [ ] Basic editing tools available
- [ ] Storage limit enforced

**Technical Specs:**
- Store images in backend (S3 or similar)
- Thumbnail generation for performance
- Image compression on upload
- CDN for fast delivery
- Metadata stored in database

**Mike Success Metrics:**
- Library usage: 60%+
- Time saved: 40%+
- Image reuse rate: 50%+

---

### 2.3 Future Enhancements (P2-P3)

#### 2.3.1 Team Collaboration (P2)

**Feature:** Multi-User Account Management
- **Priority:** P2 (Future)
- **Primary Persona:** Sarah (agency work)
- **User Story:** As Sarah, I want to collaborate with my team on client accounts so we can coordinate content.

**Requirements:**
- Invite team members
- Role-based permissions (admin, editor, viewer)
- Activity log for accountability
- Comment on scheduled tweets
- Approval workflow for sensitive accounts

---

#### 2.3.2 Instagram & LinkedIn Integration (P2)

**Feature:** Cross-Platform Scheduling
- **Priority:** P2 (Future)
- **Primary Persona:** All personas
- **User Story:** As a user, I want to schedule posts across platforms so I can manage all social media in one place.

**Requirements:**
- OAuth for Instagram and LinkedIn
- Platform-specific content formatting
- Cross-post to multiple platforms
- Platform-specific analytics

---

#### 2.3.3 AI Content Suggestions (P3)

**Feature:** AI-Powered Content Ideas
- **Priority:** P3 (Long-term)
- **Primary Persona:** Mike, Uzor
- **User Story:** As Uzor, I want AI to suggest content ideas so I never run out of things to post.

**Requirements:**
- Analyze trending topics
- Suggest content based on past performance
- Generate tweet variations
- Hashtag recommendations

---

#### 2.3.4 Advanced Analytics (P3)

**Feature:** Competitor Analysis & Benchmarking
- **Priority:** P3 (Long-term)
- **Primary Persona:** Uzor, Sarah
- **User Story:** As Uzor, I want to compare my performance to competitors so I can improve my strategy.

**Requirements:**
- Track competitor accounts
- Benchmark against industry averages
- Sentiment analysis
- Follower growth tracking

---

#### 2.1.3 Dashboard & Calendar View

**Feature:** View Scheduled Tweets
- **Priority:** P0 (Critical)
- **User Story:** As a user, I want to see all my scheduled tweets in one place so that I can manage my content calendar.

**Requirements:**
- List view of scheduled tweets
- Chronological ordering
- Tweet preview (content, time, account)
- Pull-to-refresh functionality
- Empty state for no tweets
- Filter by account

**Acceptance Criteria:**
- [ ] Tweets load on screen open
- [ ] Pull-to-refresh updates list
- [ ] Empty state shows helpful message
- [ ] Each tweet shows content preview
- [ ] Scheduled time displayed clearly
- [ ] Account indicator visible

**Technical Specs:**
- Fetch tweets from `/api/tweets?status=scheduled`
- Cache results for offline viewing
- Riverpod for state management
- AsyncValue for loading states

---

#### 2.1.4 Draft Management

**Feature:** Save and Manage Drafts
- **Priority:** P0 (Critical)
- **User Story:** As a user, I want to save tweet drafts so that I can refine content before scheduling.

**Requirements:**
- Auto-save drafts locally
- Manual save option
- Draft list view
- Edit draft functionality
- Delete draft option
- Draft-to-scheduled conversion

**Acceptance Criteria:**
- [ ] Drafts auto-save every 30 seconds
- [ ] Drafts persist across app restarts
- [ ] User can edit existing drafts
- [ ] User can delete drafts
- [ ] User can schedule drafts
- [ ] Draft count visible in tab

**Technical Specs:**
- Store drafts in Hive local database
- Auto-save with debouncing
- Sync drafts to backend (optional)
- Draft model with Hive adapter

---

---

#### 2.1.8 Settings & Preferences

**Feature:** User Settings
- **Priority:** P1 (High)
- **User Story:** As a user, I want to customize app behavior so that it works best for my workflow.

**Requirements:**
- Notification preferences
- Default scheduling time
- Auto-save interval
- Theme selection (light/dark)
- Timezone settings
- Account management

**Acceptance Criteria:**
- [ ] Settings persist across sessions
- [ ] Changes apply immediately
- [ ] Default values provided
- [ ] Validation for invalid inputs
- [ ] Reset to defaults option

**Technical Specs:**
- Store settings in Hive
- Settings provider with Riverpod
- Reactive updates across app
- Migration for settings schema changes

---

## 3. User Experience & Design

### 3.1 Design Principles (Uzor-Focused)

**Efficiency First:**
- Minimize taps to complete tasks (< 5 taps for scheduling)
- Quick actions always accessible
- Smart defaults reduce decision fatigue
- Keyboard shortcuts for power users

**Clarity & Confidence:**
- Always show active account prominently
- Clear visual feedback for all actions
- Prevent errors before they happen
- Undo/redo for critical actions

**Reliability:**
- Zero data loss (auto-save everything)
- Offline-first architecture
- Clear sync status indicators
- Graceful error handling

**Speed:**
- < 2 second load times
- Instant UI feedback
- Background sync
- Optimistic updates

### 3.2 Information Architecture

**Primary Navigation (Bottom Tabs):**
1. Dashboard (Home icon)
2. Drafts (Document icon with badge)
3. Analytics (Chart icon)
4. Settings (Gear icon)

**Top Bar (Always Visible):**
- Account switcher (left): [Avatar] @username ▼
- Connectivity status (right): [Online/Offline] [Queue: N]
- App title (center, only on dashboard)

**Floating Action Button:**
- Compose new tweet (always accessible)
- Primary action on all screens

### 3.3 Key User Flows (Uzor Journey)

**Flow 1: Quick Schedule Tweet (< 30 seconds)**
1. Tap FAB
2. Type tweet content
3. Tap quick preset (e.g., "Tomorrow 9AM")
4. Confirm
5. Success notification

**Flow 2: Switch Accounts (< 3 seconds)**
1. Tap account badge in top bar
2. Select account from list
3. Dashboard updates instantly

**Flow 3: Check Analytics & Export (< 2 minutes)**
1. Tap Analytics tab
2. View engagement rate and trends
3. Tap Export button
4. Share image with manager

**Flow 4: Offline Scheduling**
1. Lose internet connection
2. Offline indicator appears
3. Schedule tweet normally
4. Tweet queued automatically
5. Regain connection
6. Auto-sync with notification

**Flow 5: Draft Recovery**
1. App crashes while composing
2. Reopen app
3. Notification: "1 draft recovered"
4. Tap to resume editing

### 3.4 Visual Design

**Color Palette:**
- Primary: Twitter Blue (#1DA1F2)
- Success: Green (#17BF63)
- Warning: Orange (#FFAD1F)
- Error: Red (#E0245E)
- Background: White/Dark (theme-dependent)
- Text: Gray scale (#14171A, #657786, #AAB8C2)

**Typography:**
- Headings: SF Pro Display (iOS), Roboto (Android)
- Body: SF Pro Text (iOS), Roboto (Android)
- Monospace: SF Mono (iOS), Roboto Mono (Android)

**Spacing:**
- Base unit: 8px
- Small: 8px
- Medium: 16px
- Large: 24px
- XLarge: 32px

**Components:**
- AppButton: Consistent button styling
- AppTextField: Consistent input styling
- AppCard: Consistent card styling
- LoadingWidget: Shimmer effect
- ErrorWidget: Retry button
- EmptyStateWidget: Helpful illustrations

---

## 4. Technical Architecture

### 4.1 Frontend Stack

**Framework:** Flutter 3.x
- Cross-platform (iOS, Android)
- Hot reload for fast development
- Rich widget ecosystem

**State Management:** Riverpod 2.4.10
- Code generation with @riverpod
- Type-safe providers
- Automatic disposal
- DevTools integration

**Local Storage:**
- Hive 2.2.3: Structured data (settings, drafts, queue)
- flutter_secure_storage: Sensitive data (tokens)
- Hive adapters for custom models

**Code Generation:**
- Freezed: Immutable models
- json_serializable: JSON parsing
- build_runner: Code generation orchestration

**Key Packages:**
- connectivity_plus: Network detection
- fl_chart: Analytics visualizations
- image_picker: Image selection
- flutter_local_notifications: Push notifications
- intl: Date/time formatting

### 4.2 Backend Stack

**Framework:** Django 5.x
- Python-based web framework
- Django Ninja for REST API
- Django ORM for database

**Database:**
- Development: SQLite
- Production: PostgreSQL
- Redis: Celery task queue

**Task Queue:**
- Celery: Scheduled tweet posting
- Redis: Message broker
- Beat: Periodic task scheduler

**Authentication:**
- OAuth 1.0a for Twitter
- JWT for session management
- Token refresh mechanism

### 4.3 API Design

**Base URL:** `http://localhost:8001/api` (dev)

**Endpoints:**

```
POST   /auth/login          - Twitter OAuth
POST   /auth/logout         - End session
GET    /auth/me             - Current user

GET    /tweets              - List tweets (filter by status, account)
POST   /tweets              - Create tweet
GET    /tweets/{id}         - Get tweet details
PUT    /tweets/{id}         - Update tweet
DELETE /tweets/{id}         - Delete tweet

GET    /drafts              - List drafts
POST   /drafts              - Create draft
PUT    /drafts/{id}         - Update draft
DELETE /drafts/{id}         - Delete draft

GET    /analytics           - Get analytics (filter by date, account)
GET    /analytics/optimal   - Get optimal posting times

GET    /accounts            - List connected accounts
POST   /accounts            - Add account
DELETE /accounts/{id}       - Remove account
PUT    /accounts/{id}/active - Set active account
```

**Response Format:**
```json
{
  "success": true,
  "data": {...},
  "error": null
}
```

**Error Format:**
```json
{
  "success": false,
  "data": null,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Tweet content exceeds 280 characters"
  }
}
```

### 4.4 Data Models

**Tweet:**
```dart
@freezed
class Tweet with _$Tweet {
  factory Tweet({
    required String id,
    required String content,
    String? imageUrl,
    required DateTime scheduledTime,
    required String status, // scheduled, posted, failed
    required String accountId,
    TweetAnalytics? analytics,
  }) = _Tweet;
}
```

**Draft:**
```dart
@freezed
class DraftModel with _$DraftModel {
  factory DraftModel({
    required String id,
    required String content,
    String? imageUrl,
    DateTime? scheduledTime,
    required DateTime lastModified,
    required String accountId,
  }) = _DraftModel;
}
```

**QueuedTweet:**
```dart
@freezed
class QueuedTweetModel with _$QueuedTweetModel {
  factory QueuedTweetModel({
    required String id,
    required String content,
    String? imageUrl,
    required DateTime scheduledTime,
    required String accountId,
    required int retryCount,
    String? errorMessage,
  }) = _QueuedTweetModel;
}
```

**UserSettings:**
```dart
@freezed
class UserSettings with _$UserSettings {
  factory UserSettings({
    @Default(true) bool notificationsEnabled,
    @Default(true) bool autoSaveEnabled,
    @Default(30) int autoSaveInterval,
    @Default('light') String theme,
    @Default('UTC') String timezone,
  }) = _UserSettings;
}
```

### 4.5 State Management Architecture

**Provider Types:**
- **StateProvider:** Simple state (active account)
- **FutureProvider:** Async data (tweets, analytics)
- **StreamProvider:** Real-time updates (connectivity)
- **NotifierProvider:** Complex state with methods

**Key Providers:**
```dart
@riverpod
class TweetList extends _$TweetList {
  Future<List<Tweet>> build() async {
    return await ref.read(tweetServiceProvider).getTweets();
  }
  
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => 
      ref.read(tweetServiceProvider).getTweets()
    );
  }
}

@riverpod
Stream<ConnectivityResult> connectivity(ConnectivityRef ref) {
  return Connectivity().onConnectivityChanged;
}

@riverpod
class ActiveAccount extends _$ActiveAccount {
  String? build() {
    return ref.read(hiveSettingsProvider).getActiveAccount();
  }
  
  void setAccount(String accountId) {
    state = accountId;
    ref.read(hiveSettingsProvider).setActiveAccount(accountId);
  }
}
```

### 4.6 Offline Architecture

**Strategy:** Offline-first with optimistic updates

**Queue Management:**
1. User creates tweet while offline
2. Tweet stored in Hive queue
3. UI shows "Queued" status
4. Connectivity listener detects online
5. Queue processor syncs to backend
6. Success: Remove from queue, add to scheduled
7. Failure: Keep in queue, show error, retry with backoff

**Sync Logic:**
```dart
@riverpod
class QueueProcessor extends _$QueueProcessor {
  Future<void> processQueue() async {
    final queue = await ref.read(hiveQueueProvider).getQueue();
    
    for (final tweet in queue) {
      try {
        await ref.read(tweetServiceProvider).createTweet(tweet);
        await ref.read(hiveQueueProvider).remove(tweet.id);
        ref.read(notificationProvider).show('Tweet scheduled');
      } catch (e) {
        await ref.read(hiveQueueProvider).incrementRetry(tweet.id);
        if (tweet.retryCount >= 3) {
          ref.read(notificationProvider).show('Failed to schedule tweet');
        }
      }
    }
  }
}
```

### 4.7 Security

**Token Storage:**
- OAuth tokens in flutter_secure_storage
- Encrypted at rest
- Never logged or exposed

**API Security:**
- HTTPS only in production
- JWT with 30-day expiration
- Token refresh on 401 responses
- Rate limiting on backend

**Data Privacy:**
- No analytics tracking without consent
- Local data encrypted
- GDPR-compliant data export
- Account deletion removes all data

---

## 5. Development Roadmap

### 5.1 Phase Breakdown

**Phase 1: Foundation (Week 1) ✅**
- Models with Freezed
- API service layer
- Riverpod providers
- Basic navigation

**Phase 2: Authentication (Week 1) ✅**
- Twitter OAuth
- Demo mode
- Session management
- Token storage

**Phase 3: Core Features (Week 2) ✅**
- Tweet composer
- Dashboard
- Draft management
- Basic scheduling

**Phase 4: Analytics (Week 2) ✅**
- Metrics display
- Charts with fl_chart
- Date filtering
- Mock data

**Phase 5: Multi-Account (Week 3) ✅**
- Account switching
- Account filtering
- Visual indicators
- Credential management

**Phase 6: Settings (Week 3) ✅**
- User preferences
- Hive persistence
- Theme support
- Notification settings

**Phase 7: UX Polish (Week 4) ✅**
- Loading states
- Error handling
- Validation
- Empty states

**Phase 8: Offline & Reliability (Week 4) ✅**
- Hive integration
- Offline queue
- Auto-save drafts
- Local notifications

**Phase 9: Uzor Enhancements (Week 5) 🔄 NEXT**
- Quick schedule presets
- Prominent account indicator
- Enhanced analytics with ROI
- Queue visibility
- Optimal time suggestions (P1)

**Phase 10: Production Ready (Week 6)**
- Backend PostgreSQL migration
- Background notification service
- Pagination
- Image caching
- Performance optimization

### 5.2 Testing Strategy

**Unit Tests:**
- Model serialization
- Provider logic
- Validation helpers
- Date/time utilities

**Widget Tests:**
- Component rendering
- User interactions
- State updates
- Error states

**Integration Tests:**
- End-to-end flows
- API integration
- Offline scenarios
- Multi-account switching

**Manual Testing:**
- Uzor user journey
- All personas
- Edge cases
- Performance

### 5.3 Success Criteria

**MVP Launch (Phase 1-8):**
- [ ] 0 errors in flutter analyze
- [ ] All P0 features implemented
- [ ] Uzor can complete primary flows
- [ ] < 2 second load times
- [ ] 95%+ offline success rate
- [ ] 0% draft loss rate

**Post-Launch (Phase 9-10):**
- [ ] 70%+ quick preset adoption
- [ ] < 3 second account switching
- [ ] 60%+ optimal time adoption
- [ ] 4.5/5 user satisfaction
- [ ] 70% 30-day retention

---

## 6. Risks & Mitigation

### 6.1 Technical Risks

**Risk:** Twitter API rate limits
- **Impact:** High
- **Mitigation:** Cache aggressively, batch requests, show limits to users

**Risk:** Offline sync conflicts
- **Impact:** Medium
- **Mitigation:** Last-write-wins strategy, conflict resolution UI

**Risk:** Token expiration
- **Impact:** High
- **Mitigation:** Automatic refresh, graceful re-auth flow

**Risk:** Background task limitations (iOS)
- **Impact:** Medium
- **Mitigation:** Use WorkManager, educate users on limitations

### 6.2 Product Risks

**Risk:** Low user adoption
- **Impact:** High
- **Mitigation:** Focus on Uzor persona, solve real pain points, iterate quickly

**Risk:** Competitor features
- **Impact:** Medium
- **Mitigation:** Differentiate on speed and reliability, not feature count

**Risk:** Platform policy changes
- **Impact:** High
- **Mitigation:** Monitor Twitter API changes, have contingency plans

### 6.3 Business Risks

**Risk:** Monetization challenges
- **Impact:** Medium
- **Mitigation:** Freemium model, premium features for power users

**Risk:** Support burden
- **Impact:** Medium
- **Mitigation:** Comprehensive docs, in-app help, community forum

---

## 7. Appendix

### 7.1 Glossary

- **P0/P1/P2/P3:** Priority levels (0=critical, 3=future)
- **Riverpod:** Flutter state management library
- **Freezed:** Code generation for immutable models
- **Hive:** NoSQL local database for Flutter
- **Celery:** Distributed task queue for Python
- **OAuth:** Open standard for access delegation

### 7.2 References

- Flutter Documentation: https://flutter.dev
- Riverpod Documentation: https://riverpod.dev
- Twitter API: https://developer.twitter.com
- Django Documentation: https://djangoproject.com

### 7.3 Change Log

- **2026-02-01:** Updated with Uzor persona and triage findings
  - Promoted Analytics and Offline to P0
  - Added quick schedule presets
  - Added prominent account indicator
  - Added ROI metrics and export
  - Added queue visibility
  - Added optimal time suggestions (P1)
  - Updated success metrics
  - Enhanced user flows

- **2026-01-25:** Initial PRD creation
  - Defined MVP scope
  - Created initial personas
  - Outlined 8-phase development plan

---

**Document Status:** Living Document - Single Source of Truth
**Last Updated:** 2026-02-01
**Next Review:** After Phase 9 completion

**Requirements:**
- Notification preferences
- Auto-save drafts toggle
- Default posting time
- Theme selection (light/dark)
- Account management
- Sign out option

**Acceptance Criteria:**
- [ ] Settings persist across sessions
- [ ] Notification toggles work
- [ ] Auto-save can be disabled
- [ ] Theme changes apply immediately
- [ ] Sign out clears all data

**Technical Specs:**
- Store settings in Hive
- Settings model with JSON serialization
- Riverpod provider for settings state
- Persist on every change

---

### 2.2 Advanced Features (Post-MVP)

#### 2.2.1 Offline Support

**Feature:** Offline Queue & Sync
- **Priority:** P1 (High)
- **User Story:** As a user, I want to schedule tweets even without internet so that I can work anywhere.

**Requirements:**
- Queue tweets when offline
- Auto-sync when connection restored
- Offline indicator
- Queue status visibility
- Manual sync trigger

**Acceptance Criteria:**
- [ ] Tweets queue when offline
- [ ] Sync happens automatically online
- [ ] User sees offline indicator
- [ ] Queue count visible
- [ ] Failed tweets stay in queue

**Technical Specs:**
- Use `connectivity_plus` for detection
- Store queue in Hive
- Listen to connectivity changes
- Retry failed syncs

---

#### 2.2.2 Local Notifications

**Feature:** Scheduled Tweet Reminders
- **Priority:** P2 (Medium)
- **User Story:** As a user, I want notifications before tweets post so that I can make last-minute changes.

**Requirements:**
- Notification 5 minutes before post
- Post success notification
- Post failure notification
- Notification settings
- Tap to open app

**Acceptance Criteria:**
- [ ] Notification shows 5 min before
- [ ] Success notification on post
- [ ] Failure notification with error
- [ ] User can disable notifications
- [ ] Tap opens relevant screen

**Technical Specs:**
- Use `flutter_local_notifications`
- Schedule notifications with tweets
- Cancel on tweet deletion
- Handle notification taps

---

#### 2.2.3 Thread Support

**Feature:** Tweet Threads
- **Priority:** P2 (Medium)
- **User Story:** As a content creator, I want to create tweet threads so that I can share longer content.

**Requirements:**
- Multi-tweet composition
- Thread preview
- Reorder tweets in thread
- Schedule entire thread
- Thread analytics

**Acceptance Criteria:**
- [ ] User can add multiple tweets
- [ ] Tweets numbered in thread
- [ ] User can reorder tweets
- [ ] Thread posts sequentially
- [ ] Analytics show thread performance

---

#### 2.2.4 Media Library

**Feature:** Reusable Media Assets
- **Priority:** P3 (Low)
- **User Story:** As a user, I want to save frequently used images so that I can reuse them easily.

**Requirements:**
- Upload and store images
- Image gallery view
- Search/filter images
- Tag images
- Quick insert into tweets

---

#### 2.2.5 Content Calendar

**Feature:** Visual Calendar View
- **Priority:** P2 (Medium)
- **User Story:** As a user, I want to see my tweets in a calendar so that I can visualize my posting schedule.

**Requirements:**
- Month/week/day views
- Drag-and-drop rescheduling
- Color coding by account
- Gap identification
- Quick add from calendar

---

## 3. Technical Architecture

### 3.1 Technology Stack

**Frontend (Mobile):**
- Framework: Flutter 3.x
- Language: Dart
- State Management: Riverpod 2.4.10
- Local Storage: Hive 2.2.3
- Code Generation: Freezed, json_serializable
- HTTP Client: http 1.2.0
- Authentication: twitter_login 4.4.2

**Backend:**
- Framework: Django 5.x
- API: Django Ninja
- Database: PostgreSQL (production), SQLite (development)
- Task Queue: Celery
- Message Broker: Redis
- Authentication: OAuth 1.0a

**Infrastructure:**
- Hosting: AWS/Heroku
- CDN: CloudFront
- Storage: S3 (images)
- Monitoring: Sentry
- Analytics: Mixpanel

### 3.2 System Architecture

```
┌─────────────────┐
│  Flutter App    │
│  (iOS/Android)  │
└────────┬────────┘
         │ HTTPS/REST
         ▼
┌─────────────────┐
│  Django Backend │
│  (API Server)   │
└────────┬────────┘
         │
    ┌────┴────┐
    ▼         ▼
┌────────┐ ┌────────┐
│ PostgreSQL│ │ Redis  │
│ Database  │ │ Cache  │
└────────┘ └────────┘
         │
         ▼
    ┌────────┐
    │ Celery │
    │ Worker │
    └────────┘
         │
         ▼
    ┌────────┐
    │Twitter │
    │  API   │
    └────────┘
```

### 3.3 Data Models

**User:**
```dart
class User {
  int id;
  String email;
  DateTime createdAt;
}
```

**TwitterAccount:**
```dart
class TwitterAccount {
  int id;
  int userId;
  String twitterUserId;
  String username;
  String accessToken;
  String accessTokenSecret;
  DateTime createdAt;
}
```

**Tweet:**
```dart
class Tweet {
  int id;
  int accountId;
  String content;
  DateTime? scheduledTime;
  DateTime? postedAt;
  String status; // draft, scheduled, posted, failed
  List<String>? imagePaths;
  DateTime createdAt;
}
```

**TweetAnalytics:**
```dart
class TweetAnalytics {
  int tweetId;
  int impressions;
  int engagements;
  int likes;
  int retweets;
  int replies;
  DateTime fetchedAt;
}
```

**UserSettings:**
```dart
class UserSettings {
  bool notificationsEnabled;
  bool beforePostNotification;
  bool postSuccessNotification;
  bool postFailureNotification;
  String defaultPostingTime;
  bool autoSaveDrafts;
  String theme;
}
```

### 3.4 API Endpoints

**Authentication:**
- `POST /api/auth/twitter` - Initiate OAuth flow
- `POST /api/auth/callback` - OAuth callback
- `POST /api/auth/logout` - Logout user

**Tweets:**
- `GET /api/tweets` - List tweets (with filters)
- `POST /api/tweets` - Create tweet
- `GET /api/tweets/{id}` - Get tweet details
- `PUT /api/tweets/{id}` - Update tweet
- `DELETE /api/tweets/{id}` - Delete tweet

**Analytics:**
- `GET /api/analytics/overview` - Overview metrics
- `GET /api/analytics/tweets/{id}` - Tweet-specific analytics
- `GET /api/analytics/trends` - Performance trends

**Accounts:**
- `GET /api/accounts` - List user's accounts
- `POST /api/accounts` - Add new account
- `DELETE /api/accounts/{id}` - Remove account

### 3.5 Security Requirements

**Authentication:**
- OAuth 1.0a for Twitter
- Secure token storage (encrypted)
- Token refresh mechanism
- Session timeout: 30 days

**Data Protection:**
- HTTPS for all API calls
- Encrypted local storage
- No sensitive data in logs
- GDPR compliance

**API Security:**
- Rate limiting: 100 requests/minute
- Request validation
- SQL injection prevention
- XSS protection

---

## 4. User Experience

### 4.1 User Flows

**Flow 1: First-Time User Onboarding**
1. User opens app
2. Sees splash screen
3. Lands on login screen
4. Taps "Sign in with Twitter" or "Skip Login (Demo Mode)"
5. Completes OAuth flow (if Twitter)
6. Lands on empty dashboard
7. Sees empty state with "Create Tweet" CTA
8. Taps CTA to open composer
9. Creates first tweet
10. Returns to dashboard with scheduled tweet

**Flow 2: Schedule a Tweet**
1. User taps + button
2. Composer opens
3. User types tweet content
4. Character counter updates
5. User taps schedule icon
6. Date picker opens
7. User selects date
8. Time picker opens
9. User selects time
10. User taps "Schedule"
11. Success message shows
12. Returns to dashboard
13. Tweet appears in list

**Flow 3: Manage Multiple Accounts**
1. User taps Settings
2. Taps "Multiple accounts"
3. Sees list of accounts
4. Taps "Add account"
5. Completes OAuth for new account
6. New account appears in list
7. User taps account to switch
8. Dashboard updates with new account's tweets
9. Composer uses new account for posting

**Flow 4: View Analytics**
1. User taps Analytics tab
2. Metrics load
3. User sees overview cards
4. User scrolls to see trends
5. User taps date filter
6. Selects date range
7. Analytics update
8. User views top tweets

**Flow 5: Work Offline**
1. User loses internet connection
2. Offline indicator appears
3. User creates tweet
4. Taps "Post"
5. Tweet queued message shows
6. Tweet added to queue
7. User regains connection
8. Queue syncs automatically
9. Success notification shows

### 4.2 UI/UX Principles

**Design System:**
- Color Palette:
  - Primary: #38E07B (Green)
  - Background: #111714 (Dark)
  - Card: #1C2620 (Dark Green)
  - Border: #3D5245 (Medium Green)
  - Text Primary: #FFFFFF (White)
  - Text Secondary: #9EB7A8 (Gray Green)

**Typography:**
- Heading: 18px, Bold
- Title: 16px, Medium
- Body: 16px, Regular
- Caption: 14px, Regular

**Spacing:**
- Base unit: 8px
- Small: 8px
- Medium: 16px
- Large: 24px
- XLarge: 32px

**Components:**
- Buttons: Rounded (12px), Full width
- Cards: Rounded (12px), Border + Background
- Inputs: Rounded (12px), Border + Fill
- Icons: 24px standard, 20px small

**Interactions:**
- Tap targets: Minimum 44x44px
- Feedback: Immediate visual response
- Loading: Spinner with message
- Errors: Red text with retry option
- Success: Green snackbar, 2 seconds

### 4.3 Accessibility

**Requirements:**
- Screen reader support
- Minimum contrast ratio: 4.5:1
- Tap targets: 44x44px minimum
- Keyboard navigation support
- Text scaling support
- Color-blind friendly palette

---

## 5. Performance Requirements

### 5.1 Speed & Responsiveness

**Load Times:**
- App launch: < 2 seconds
- Screen transitions: < 300ms
- API responses: < 1 second
- Image loading: < 2 seconds

**Responsiveness:**
- UI interactions: < 100ms feedback
- Scroll performance: 60 FPS
- Animation smoothness: 60 FPS

### 5.2 Scalability

**User Scale:**
- Support 100,000 concurrent users
- Handle 1M tweets/day
- Store 10M tweets in database

**Data Limits:**
- Max tweets per user: 10,000
- Max accounts per user: 10
- Max images per tweet: 4
- Max image size: 5MB

### 5.3 Reliability

**Uptime:**
- Target: 99.9% uptime
- Planned maintenance: < 4 hours/month
- Incident response: < 1 hour

**Data Integrity:**
- Zero data loss
- Automatic backups: Daily
- Backup retention: 30 days

---

## 6. Testing Strategy

### 6.1 Testing Types

**Unit Tests:**
- Models: 100% coverage
- Services: 90% coverage
- Providers: 90% coverage
- Utilities: 100% coverage

**Widget Tests:**
- All screens: Basic rendering
- Critical flows: Full interaction
- Custom widgets: All variants

**Integration Tests:**
- End-to-end user flows
- API integration
- OAuth flow
- Offline sync

**Manual Testing:**
- UI/UX review
- Accessibility testing
- Device compatibility
- Performance testing

### 6.2 Test Scenarios

**Critical Paths:**
1. User authentication
2. Tweet scheduling
3. Draft management
4. Account switching
5. Offline queue sync

**Edge Cases:**
1. No internet connection
2. API failures
3. Invalid tokens
4. Character limit exceeded
5. Past date selection
6. Empty states
7. Large data sets

---

## 7. Launch Plan

### 7.1 Phased Rollout

**Phase 1: Alpha (Week 1-2)**
- Internal testing
- 10 alpha testers
- Core features only
- Bug fixes and polish

**Phase 2: Beta (Week 3-6)**
- Closed beta
- 100 beta testers
- All MVP features
- Feedback collection
- Performance optimization

**Phase 3: Soft Launch (Week 7-8)**
- Limited public release
- 1,000 users
- Monitor metrics
- Fix critical issues
- Prepare for scale

**Phase 4: Public Launch (Week 9+)**
- Full public release
- Marketing campaign
- App Store optimization
- User acquisition
- Continuous improvement

### 7.2 Success Criteria

**Launch Metrics:**
- 1,000 downloads in first week
- 4.0+ star rating
- < 5% crash rate
- 50% 7-day retention
- 100 tweets scheduled/day

---

## 8. Risks & Mitigation

### 8.1 Technical Risks

**Risk 1: Twitter API Changes**
- Impact: High
- Probability: Medium
- Mitigation: Monitor API updates, maintain flexibility, have fallback plans

**Risk 2: OAuth Flow Failures**
- Impact: Critical
- Probability: Low
- Mitigation: Comprehensive error handling, demo mode fallback, clear user messaging

**Risk 3: Celery Task Failures**
- Impact: High
- Probability: Medium
- Mitigation: Retry logic, dead letter queue, monitoring alerts

**Risk 4: Database Performance**
- Impact: Medium
- Probability: Medium
- Mitigation: Indexing, query optimization, caching, read replicas

### 8.2 Business Risks

**Risk 1: Low User Adoption**
- Impact: High
- Probability: Medium
- Mitigation: User research, beta testing, marketing, referral program

**Risk 2: Competitor Features**
- Impact: Medium
- Probability: High
- Mitigation: Unique value props, rapid iteration, user feedback

**Risk 3: Twitter Policy Changes**
- Impact: Critical
- Probability: Low
- Mitigation: Terms compliance, legal review, alternative platforms

---

## 9. Future Roadmap

### 9.1 Q1 2026 (Current)
- ✅ MVP launch
- ✅ Core features complete
- ✅ Beta testing
- 🔄 Public launch

### 9.2 Q2 2026
- Thread support
- Content calendar view
- Advanced analytics
- Team collaboration features

### 9.3 Q3 2026
- Media library
- AI-powered suggestions
- Bulk scheduling
- CSV import/export

### 9.4 Q4 2026
- Instagram integration
- LinkedIn integration
- White-label solution
- Enterprise features

---

## 10. Appendix

### 10.1 Glossary

- **OAuth:** Open Authorization protocol for secure API access
- **Celery:** Distributed task queue for Python
- **Riverpod:** State management library for Flutter
- **Hive:** Lightweight NoSQL database for Flutter
- **Freezed:** Code generation for immutable classes

### 10.2 References

- Twitter API Documentation: https://developer.twitter.com/en/docs
- Flutter Documentation: https://flutter.dev/docs
- Django Documentation: https://docs.djangoproject.com/
- Material Design Guidelines: https://material.io/design

### 10.3 Change Log

| Version | Date | Changes | Author |
|---------|------|---------|--------|
| 1.0 | 2026-02-01 | Initial PRD | Product Team |

---

**Document Status:** Active  
**Next Review:** 2026-03-01  
**Stakeholders:** Product, Engineering, Design, Marketing
