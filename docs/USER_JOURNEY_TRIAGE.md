# User Journey Triage Document
# Legal Village - Complete User Coverage Analysis

**Version:** 1.0  
**Date:** February 1, 2026  
**Purpose:** Ensure all user personas have complete, well-documented journeys from end-to-end

---

## Executive Summary

This document performs a comprehensive triage between user personas, feature lists, and user flows to identify gaps and ensure complete documentation coverage. The analysis focuses on mapping every feature to specific user journeys and validating that no user type is under-documented.

### Key Findings
- **Current Personas**: 3 documented (Client, Lawyer, Admin)
- **Missing Persona**: "Uzor" not found in existing documentation
- **Documentation Status**: Client and Lawyer journeys well-documented; Admin journeys under-documented
- **Critical Gaps**: Admin workflows, lawyer onboarding verification, payment/billing features

---

## Persona Analysis

### Existing Personas

#### 1. Sarah - The Client (Well Documented)
**Profile:**
- Age: 32, Retail worker, $35,000/year
- Legal Issue: Landlord dispute
- Tech Savvy: Moderate

**Documented Journeys:** ✓ Complete
- Onboarding and registration
- Case submission with documents
- Communication with lawyer
- Case tracking and updates
- Document management
- Notification handling
- Search and filtering

**Coverage Score:** 95%

**Missing Elements:**
- Payment for premium features (if applicable)
- Rating and review system details
- Case closure and feedback
- Referral system
- Multi-case management

---

#### 2. Michael - The Pro Bono Lawyer (Well Documented)
**Profile:**
- Age: 45, Corporate lawyer, 15 years experience
- Specialization: Housing law
- Tech Savvy: High

**Documented Journeys:** ✓ Mostly Complete
- Registration and credential verification
- Profile setup with specializations
- Dashboard overview
- Case review and acceptance
- Active case management
- Status updates
- Case transfer initiation
- Communication with clients
- Document upload and management

**Coverage Score:** 85%

**Missing Elements:**
- Credential verification process (lawyer side)
- Rejection handling (when admin declines)
- Pro bono hours tracking details
- Calendar/scheduling integration
- Bulk case operations
- Performance analytics
- Peer consultation features
- Continuing education tracking

---

#### 3. Jennifer - Legal Aid Coordinator/Admin (Under-Documented)
**Profile:**
- Age: 38, Non-profit director
- Organization: Local legal aid society
- Tech Savvy: Moderate

**Documented Journeys:** ⚠️ Incomplete
- Case transfer approval (partial)
- Lawyer verification (mentioned, not detailed)

**Coverage Score:** 30%

**Critical Missing Elements:**
- Complete onboarding journey
- Dashboard and analytics views
- User management workflows
- Lawyer credential verification process
- Case quality monitoring
- Report generation
- System configuration
- Dispute resolution
- Platform moderation
- Bulk operations
- Organization management
- Volunteer coordination

---

### Missing Persona: "Uzor"

**Status:** Not found in existing documentation

**Possible Interpretations:**
1. **Typo/Alternative name** for existing persona
2. **New user type** not yet documented
3. **Specific user scenario** within existing personas

**Recommended Action:** Clarify Uzor persona definition

**Potential Uzor Persona Options:**

#### Option A: Uzor - The First-Time Legal Help Seeker
- Complete novice to legal system
- Low tech literacy
- Urgent need (eviction, deportation, etc.)
- Non-English primary language
- Requires maximum hand-holding

#### Option B: Uzor - The Paralegal/Legal Assistant
- Works with lawyers on platform
- Manages case documentation
- Coordinates between lawyer and client
- Handles administrative tasks
- Needs case collaboration tools

#### Option C: Uzor - The Legal Organization Manager
- Manages multiple lawyers
- Oversees organization's pro bono program
- Needs reporting and analytics
- Coordinates with bar associations
- Tracks organizational impact

---

## Feature-to-Journey Mapping

### Core Features Coverage

#### Authentication & Authorization
| Feature | Client | Lawyer | Admin | Uzor | Status |
|---------|--------|--------|-------|------|--------|
| Email/Password Registration | ✓ | ✓ | ✗ | ? | Partial |
| Social Login (Google/Apple) | ✓ | ✓ | ✗ | ? | Partial |
| Email Verification | ✓ | ✓ | ✗ | ? | Partial |
| Biometric Auth | ✓ | ✓ | ✗ | ? | Partial |
| Password Reset | ✓ | ✓ | ✗ | ? | Partial |
| Multi-device Login | ✓ | ✓ | ✗ | ? | Partial |
| Role Selection | ✓ | ✓ | ✗ | ? | Partial |
| Profile Management | ✓ | ✓ | ✗ | ? | Partial |

**Gap:** Admin authentication and profile management not documented

---

#### Case Management
| Feature | Client | Lawyer | Admin | Uzor | Status |
|---------|--------|--------|-------|------|--------|
| Case Submission | ✓ | N/A | N/A | ? | Complete |
| Case Review | N/A | ✓ | ✓ | ? | Partial |
| Case Assignment | Auto | ✓ | ✓ | ? | Partial |
| Case Acceptance/Decline | N/A | ✓ | N/A | ? | Complete |
| Status Updates | View | Edit | View | ? | Complete |
| Case Transfer Request | N/A | ✓ | N/A | ? | Complete |
| Case Transfer Approval | N/A | N/A | ✓ | ? | Partial |
| Case Closure | ✓ | ✓ | ✓ | ? | Missing |
| Case Reopening | ✓ | ✓ | ✓ | ? | Missing |
| Case History | ✓ | ✓ | ✓ | ? | Complete |
| Case Notes (Private) | N/A | ✓ | ✓ | ? | Mentioned |
| Case Tags/Labels | ✗ | ✗ | ✗ | ? | Missing |
| Case Priority | ✗ | ✗ | ✗ | ? | Missing |
| Bulk Case Operations | N/A | ✗ | ✗ | ? | Missing |

**Gaps:** 
- Case closure workflow not detailed
- Admin case management workflows missing
- Bulk operations not documented
- Case tagging/labeling system missing

---

#### Communication
| Feature | Client | Lawyer | Admin | Uzor | Status |
|---------|--------|--------|-------|------|--------|
| Text Messaging | ✓ | ✓ | ✗ | ? | Complete |
| File Attachments | ✓ | ✓ | ✗ | ? | Complete |
| Voice Messages | ✓ | ✓ | ✗ | ? | Complete |
| Voice Calls | ✓ | ✓ | ✗ | ? | Mentioned |
| Video Calls | ✗ | ✗ | ✗ | ? | Missing |
| Call Scheduling | ✓ | ✓ | ✗ | ? | Mentioned |
| Call Recording | ✓ | ✓ | ✗ | ? | Mentioned |
| Transcription | ✓ | ✓ | ✗ | ? | Mentioned |
| Read Receipts | ✓ | ✓ | ✗ | ? | Complete |
| Typing Indicators | ✓ | ✓ | ✗ | ? | Complete |
| Message Search | ✗ | ✗ | ✗ | ? | Missing |
| Message Export | ✗ | ✗ | ✗ | ? | Missing |
| Translation | ✗ | ✗ | ✗ | ? | Missing |

**Gaps:**
- Video calling not documented
- Message search and export missing
- Translation features missing
- Admin communication tools not documented

---

#### Document Management
| Feature | Client | Lawyer | Admin | Uzor | Status |
|---------|--------|--------|-------|------|--------|
| Document Upload | ✓ | ✓ | ✗ | ? | Complete |
| Multiple File Types | ✓ | ✓ | ✗ | ? | Complete |
| File Size Validation | ✓ | ✓ | ✗ | ? | Complete |
| Document Preview | ✓ | ✓ | ✗ | ? | Complete |
| Document Download | ✓ | ✓ | ✗ | ? | Complete |
| Document Delete | ✓ | ✓ | ✗ | ? | Complete |
| Document Annotation | ✓ | ✓ | ✗ | ? | Mentioned |
| Version History | ✓ | ✓ | ✗ | ? | Mentioned |
| Document Scanning | ✓ | ✓ | ✗ | ? | Mentioned |
| OCR/Text Extraction | ✗ | ✗ | ✗ | ? | Missing |
| Document Templates | ✗ | ✗ | ✗ | ? | Missing |
| E-Signature | ✗ | ✗ | ✗ | ? | Missing |
| Document Sharing (External) | ✗ | ✗ | ✗ | ? | Missing |
| Document Organization | ✗ | ✗ | ✗ | ? | Missing |

**Gaps:**
- OCR and text extraction missing
- Document templates not documented
- E-signature functionality missing
- External sharing not documented
- Folder/organization system missing

---

#### Search & Filter
| Feature | Client | Lawyer | Admin | Uzor | Status |
|---------|--------|--------|-------|------|--------|
| Case Search by Title | ✓ | ✓ | ✓ | ? | Complete |
| Case Search by ID | ✓ | ✓ | ✓ | ? | Complete |
| Keyword Search | ✓ | ✓ | ✓ | ? | Complete |
| Filter by Status | ✓ | ✓ | ✓ | ? | Complete |
| Filter by Category | ✓ | ✓ | ✓ | ? | Complete |
| Filter by Date Range | ✓ | ✓ | ✓ | ? | Complete |
| Sort Options | ✓ | ✓ | ✓ | ? | Complete |
| Save Filter Presets | ✓ | ✓ | ✗ | ? | Mentioned |
| Advanced Search | ✗ | ✗ | ✗ | ? | Missing |
| Lawyer Search | N/A | N/A | ✓ | ? | Mentioned |
| Client Search | N/A | ✓ | ✓ | ? | Missing |

**Gaps:**
- Advanced search not detailed
- Client search for lawyers not documented
- Admin search capabilities under-documented

---

#### Notifications
| Feature | Client | Lawyer | Admin | Uzor | Status |
|---------|--------|--------|-------|------|--------|
| Push Notifications | ✓ | ✓ | ✗ | ? | Complete |
| In-App Notifications | ✓ | ✓ | ✗ | ? | Complete |
| Email Notifications | ✓ | ✓ | ✗ | ? | Mentioned |
| SMS Notifications | ✓ | ✓ | ✗ | ? | Mentioned |
| Notification Preferences | ✓ | ✓ | ✗ | ? | Complete |
| Quiet Hours | ✓ | ✓ | ✗ | ? | Mentioned |
| Notification Badges | ✓ | ✓ | ✗ | ? | Complete |
| Quick Actions | ✓ | ✓ | ✗ | ? | Mentioned |
| Notification History | ✓ | ✓ | ✗ | ? | Complete |

**Gaps:**
- Admin notification system not documented
- Email/SMS notification details incomplete

---

#### Audio Player
| Feature | Client | Lawyer | Admin | Uzor | Status |
|---------|--------|--------|-------|------|--------|
| Background Playback | ✓ | ✓ | ✓ | ? | Complete |
| Play/Pause Controls | ✓ | ✓ | ✓ | ? | Complete |
| Next/Previous Track | ✓ | ✓ | ✓ | ? | Complete |
| Shuffle Mode | ✓ | ✓ | ✓ | ? | Complete |
| Repeat Modes | ✓ | ✓ | ✓ | ? | Complete |
| Queue Management | ✓ | ✓ | ✓ | ? | Complete |
| Playlist Creation | ✓ | ✓ | ✓ | ? | Complete |
| Lock Screen Controls | ✓ | ✓ | ✓ | ? | Complete |
| Notification Controls | ✓ | ✓ | ✓ | ? | Complete |
| Offline Playback | ✓ | ✓ | ✓ | ? | Mentioned |
| Playback Speed | ✓ | ✓ | ✓ | ? | Mentioned |
| Sleep Timer | ✓ | ✓ | ✓ | ? | Mentioned |

**Status:** Audio player well-documented for all user types

---

## Journey Completeness Analysis

### Client Journey (Sarah) - 95% Complete

#### ✓ Fully Documented
1. First launch and welcome screen
2. Account creation and verification
3. Profile setup
4. Case submission with documents
5. Case assignment notification
6. Messaging with lawyer
7. Voice communication
8. Case status tracking
9. Document viewing and management
10. Notification handling
11. Search and filtering
12. Audio player usage

#### ⚠️ Partially Documented
1. Voice/video call scheduling (mentioned but not detailed)
2. Call recording and transcription (mentioned but not detailed)
3. Document annotation (mentioned but not detailed)

#### ✗ Missing
1. **Case closure and feedback** - What happens when case is resolved?
2. **Rating and review system** - How does client rate lawyer?
3. **Multi-case management** - Managing multiple simultaneous cases
4. **Referral system** - Referring friends to platform
5. **Payment for premium features** - If applicable
6. **Dispute resolution** - What if client is unhappy?
7. **Account deletion** - How to leave platform
8. **Data export** - Downloading personal data
9. **Emergency case escalation** - Urgent case handling
10. **Language preferences** - Multi-language support

---

### Lawyer Journey (Michael) - 85% Complete

#### ✓ Fully Documented
1. Registration with credentials
2. Profile setup with specializations
3. Dashboard overview
4. Case request review
5. Case acceptance/decline
6. Active case management
7. Status updates
8. Case transfer initiation
9. Client communication
10. Document upload
11. Audio player usage

#### ⚠️ Partially Documented
1. Credential verification (admin side, not lawyer experience)
2. Private notes (mentioned but not detailed)
3. Schedule management (mentioned but not detailed)
4. Pro bono hours tracking (mentioned but not detailed)

#### ✗ Missing
1. **Credential verification journey** - Lawyer's experience during verification
2. **Application rejection handling** - What if credentials are denied?
3. **Availability calendar** - Setting and managing availability
4. **Appointment scheduling** - Detailed scheduling workflow
5. **Pro bono hours dashboard** - Tracking and reporting hours
6. **Performance analytics** - Case success rates, client satisfaction
7. **Peer consultation** - Consulting with other lawyers
8. **Case templates** - Using templates for common cases
9. **Bulk operations** - Managing multiple cases at once
10. **Continuing education** - Tracking CLE credits
11. **Referral to specialists** - Finding and referring to other lawyers
12. **Client background check** - Verifying client eligibility
13. **Conflict of interest check** - Ensuring no conflicts
14. **Case documentation export** - Exporting case files
15. **Lawyer community features** - Forums, discussions

---

### Admin Journey (Jennifer) - 30% Complete

#### ✓ Fully Documented
None - only fragments documented

#### ⚠️ Partially Documented
1. Case transfer approval (basic flow only)
2. Lawyer verification (mentioned, not detailed)

#### ✗ Critical Missing Elements
1. **Admin onboarding** - How does admin get access?
2. **Admin dashboard** - What does admin see on login?
3. **User management** - Creating, editing, disabling users
4. **Lawyer credential verification** - Complete workflow
5. **Lawyer application review** - Approval/rejection process
6. **Case quality monitoring** - How admin monitors cases
7. **Dispute resolution** - Handling client/lawyer disputes
8. **Report generation** - Creating impact reports
9. **Analytics dashboard** - Platform metrics and KPIs
10. **System configuration** - Settings and preferences
11. **Content moderation** - Reviewing flagged content
12. **Bulk operations** - Managing multiple items
13. **Organization management** - Managing legal aid organizations
14. **Volunteer coordination** - Assigning and tracking volunteers
15. **Communication with users** - Messaging clients/lawyers
16. **Platform announcements** - Broadcasting messages
17. **Audit logs** - Viewing system activity
18. **Backup and recovery** - Data management
19. **Security monitoring** - Detecting suspicious activity
20. **Support ticket management** - Handling user issues

---

## Priority Gaps Requiring Documentation

### Priority 1: Critical (Blocks Core Functionality)

#### 1. Complete Admin Journey
**Impact:** High - Admin role is essential for platform operation  
**Current Status:** 30% documented  
**Required Documentation:**
- Admin onboarding and authentication
- Admin dashboard layout and features
- Lawyer credential verification workflow
- Case transfer approval detailed flow
- User management (CRUD operations)
- Dispute resolution process

**Estimated Documentation:** 15-20 pages

---

#### 2. Case Closure Workflow
**Impact:** High - Every case must eventually close  
**Current Status:** Not documented  
**Required Documentation:**
- Lawyer initiates closure
- Client confirmation
- Final documentation
- Rating and feedback
- Case archival
- Reopening process

**Estimated Documentation:** 3-5 pages

---

#### 3. Lawyer Credential Verification
**Impact:** High - Critical for platform trust  
**Current Status:** Mentioned only  
**Required Documentation:**
- Lawyer submits credentials
- Admin reviews documents
- Verification checks (bar association, etc.)
- Approval/rejection notification
- Appeal process
- Re-verification for expired credentials

**Estimated Documentation:** 4-6 pages

---

### Priority 2: Important (Enhances User Experience)

#### 4. Rating and Review System
**Impact:** Medium - Affects lawyer selection and quality  
**Current Status:** Not documented  
**Required Documentation:**
- Client rates lawyer after case closure
- Rating criteria (communication, expertise, etc.)
- Review submission
- Lawyer response to reviews
- Review moderation
- Rating display on profiles

**Estimated Documentation:** 2-3 pages

---

#### 5. Scheduling and Calendar Integration
**Impact:** Medium - Improves communication efficiency  
**Current Status:** Mentioned only  
**Required Documentation:**
- Lawyer sets availability
- Client requests appointment
- Scheduling interface
- Calendar sync (Google, Apple)
- Reminders and notifications
- Rescheduling and cancellation

**Estimated Documentation:** 3-4 pages

---

#### 6. Pro Bono Hours Tracking
**Impact:** Medium - Important for lawyer motivation  
**Current Status:** Mentioned only  
**Required Documentation:**
- Automatic time tracking
- Manual time entry
- Hours dashboard
- Reporting and export
- Organization-level tracking
- Certification generation

**Estimated Documentation:** 2-3 pages

---

### Priority 3: Nice to Have (Future Enhancements)

#### 7. Multi-language Support
**Impact:** Low - Expands accessibility  
**Current Status:** Not documented  

#### 8. Video Calling
**Impact:** Low - Alternative to voice calls  
**Current Status:** Not documented  

#### 9. Document Templates
**Impact:** Low - Efficiency improvement  
**Current Status:** Not documented  

#### 10. E-Signature
**Impact:** Low - Convenience feature  
**Current Status:** Not documented  

---

## Uzor Persona Recommendations

### If Uzor = New User Type

Based on gap analysis, the most valuable new persona would be:

**Uzor - The Legal Assistant/Paralegal**

**Profile:**
- Age: 28
- Role: Paralegal working with pro bono lawyers
- Tech Savvy: High
- Works for: Law firm or legal aid organization

**Unique Needs:**
- Manage cases on behalf of lawyers
- Coordinate documentation
- Schedule appointments
- Communicate with clients (on lawyer's behalf)
- Prepare case summaries
- Track deadlines and tasks

**Required Features:**
- Delegated access to lawyer's cases
- Task management system
- Document preparation tools
- Client communication (with lawyer oversight)
- Calendar management
- Case notes and summaries

**Journey Documentation Needed:**
- Onboarding as assistant
- Being granted access by lawyer
- Managing assigned tasks
- Coordinating with clients
- Preparing documents
- Reporting to lawyer

**Estimated Documentation:** 8-10 pages

---

### Alternative: If Uzor = Existing Persona Variant

If "Uzor" refers to a specific scenario within existing personas:

**Uzor as "Power User Client":**
- Multiple simultaneous cases
- Frequent platform user
- Needs advanced features
- Requires bulk operations

**Uzor as "Specialized Lawyer":**
- Immigration specialist
- Handles complex cases
- Needs advanced tools
- Requires peer consultation

---

## Recommended Action Plan

### Phase 1: Clarify Uzor Persona (Week 1)
1. Define who/what Uzor represents
2. Determine if new persona or variant
3. Identify unique needs and features
4. Prioritize documentation requirements

### Phase 2: Document Critical Gaps (Weeks 2-3)
1. Complete Admin journey (Priority 1)
2. Document case closure workflow (Priority 1)
3. Detail credential verification (Priority 1)
4. Add rating/review system (Priority 2)

### Phase 3: Document Uzor Journey (Week 4)
1. Create complete Uzor persona profile
2. Map Uzor user stories
3. Document end-to-end Uzor journeys
4. Identify Uzor-specific features

### Phase 4: Fill Remaining Gaps (Weeks 5-6)
1. Scheduling and calendar (Priority 2)
2. Pro bono hours tracking (Priority 2)
3. Additional lawyer workflows
4. Enhanced client features

### Phase 5: Validation (Week 7)
1. Review all documentation for completeness
2. Validate against feature list
3. Ensure no persona is under-documented
4. Create cross-reference matrix

---

## Documentation Quality Metrics

### Current State
- **Total Personas:** 3 (Client, Lawyer, Admin)
- **Well-Documented:** 2 (Client 95%, Lawyer 85%)
- **Under-Documented:** 1 (Admin 30%)
- **Missing:** 1 (Uzor - undefined)

### Target State
- **Total Personas:** 4 (including Uzor)
- **Documentation Goal:** 90%+ for all personas
- **Critical Gaps:** 0
- **Important Gaps:** <5
- **Nice-to-Have Gaps:** Documented in backlog

### Success Criteria
- [ ] All personas have complete onboarding journeys
- [ ] All core features mapped to user journeys
- [ ] No critical workflow gaps
- [ ] Admin journey at 90%+ completeness
- [ ] Uzor persona fully defined and documented
- [ ] Cross-reference matrix complete
- [ ] All user stories have corresponding journeys

---

## Next Steps

1. **Immediate:** Clarify Uzor persona definition
2. **This Week:** Document complete Admin journey
3. **Next Week:** Add case closure and credential verification workflows
4. **Following Week:** Document Uzor journey (once defined)
5. **Ongoing:** Maintain documentation as features evolve

---

**Document Owner:** Product Team  
**Last Updated:** February 1, 2026  
**Next Review:** February 8, 2026
