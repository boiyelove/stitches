# Detailed User Flows
# Repairs - Maintenance Management System

**Version:** 2.0  
**Date:** February 1, 2026  
**Reference:** product-requirements-document.md

---

## Complete User Flows for All Features

### Flow 1: User Registration & Onboarding

**Actors:** New User, System Administrator  
**Preconditions:** User has received invitation email  
**Success Criteria:** User account created and can log in

**Steps:**
1. User opens app for first time
2. System shows welcome screen with app overview
3. User taps "Get Started"
4. System displays registration form
5. User enters:
   - Full name
   - Email address
   - Password (with strength indicator)
   - Confirm password
   - Phone number (optional)
   - Department (optional)
6. System validates:
   - Email format is correct
   - Email is not already registered
   - Password meets requirements (8+ chars, uppercase, lowercase, number)
   - Passwords match
7. User taps "Register"
8. System creates user account with "pending" status
9. System sends verification email
10. User receives email, clicks verification link
11. System activates account
12. System shows initial setup guide
13. User completes profile:
    - Uploads profile photo (optional)
    - Sets notification preferences
    - Selects preferred language
14. System shows tutorial walkthrough (can skip)
15. User completes tutorial or skips
16. System redirects to dashboard
17. **Success:** User is logged in and sees dashboard

**Alternative Flows:**
- **A1:** Email already registered
  - System shows error: "Email already in use"
  - User can try different email or go to login
- **A2:** Weak password
  - System shows error: "Password must be stronger"
  - User must enter stronger password
- **A3:** Network error during registration
  - System queues registration for retry
  - Shows message: "Registration will complete when online"

**Error Handling:**
- Invalid email format → Show inline error
- Password mismatch → Show inline error
- Server error → Show retry option
- Timeout → Save progress, allow resume

---

### Flow 2: User Login

**Actors:** Registered User  
**Preconditions:** User has active account  
**Success Criteria:** User successfully authenticated and sees dashboard

**Steps:**
1. User opens app
2. System shows login screen
3. User enters email and password
4. User taps "Login"
5. System validates credentials against local database
6. System checks user role and permissions
7. System generates session token
8. System stores token securely
9. System loads user preferences
10. System checks for pending syncs
11. System redirects to dashboard based on role:
    - Technician → Maintenance Dashboard
    - Manager → Analytics Dashboard
    - Admin → Admin Dashboard
12. **Success:** User sees personalized dashboard

**Alternative Flows:**
- **A1:** Invalid credentials
  - System shows error: "Invalid email or password"
  - User can retry (max 5 attempts)
  - After 5 failed attempts, account locked for 15 minutes
- **A2:** Forgot password
  - User taps "Forgot Password"
  - System shows password recovery screen
  - User enters email
  - System sends reset link
  - User clicks link, enters new password
  - System updates password
  - User can log in with new password
- **A3:** First login after registration
  - System shows onboarding tutorial
  - User completes or skips tutorial
  - System marks tutorial as completed
- **A4:** Offline login
  - System checks cached credentials
  - If match, allows offline access
  - Shows offline indicator
  - Syncs when connection restored

**Error Handling:**
- Network error → Allow offline login if credentials cached
- Server error → Show error message, retry option
- Account locked → Show unlock time
- Session expired → Redirect to login

---

### Flow 3: Log a Repair (Complete Flow)

**Actors:** Field Technician  
**Preconditions:** User is logged in, has assigned work order  
**Success Criteria:** Repair logged with all details, parts inventory updated

**Steps:**

**Part 1: Initiate Repair**
1. Technician opens app
2. System shows dashboard with assigned work orders
3. Technician taps work order or taps FAB "New Repair"
4. System shows repair entry screen (NewRepairEntry1)
5. Technician selects asset:
   - Option A: Search by name
   - Option B: Scan QR code (future)
   - Option C: Select from recent
6. System loads asset details and history
7. System shows previous repairs for context

**Part 2: Repair Details**
8. Technician enters repair description:
   - Types description or uses voice-to-text
   - Selects repair type (Corrective, Emergency, Preventive)
   - Sets priority (Low, Medium, High, Critical)
9. Technician records start time (auto-captured)
10. Technician takes photos of issue (optional):
    - Taps camera icon
    - Takes multiple photos
    - Photos auto-attached to repair
11. System validates required fields
12. Technician taps "Next" to continue

**Part 3: Parts and Labor**
13. System shows NewRepairEntry2 screen
14. Technician adds parts used:
    - Taps "Add Part"
    - Searches for part by name or SKU
    - Selects part from list
    - Enters quantity used
    - System checks inventory availability
    - System reserves parts
    - Repeats for all parts
15. Technician enters labor details:
    - Labor hours (auto-calculated from start time)
    - Can manually adjust if needed
    - Hourly rate (pre-filled from profile)
    - Total labor cost (auto-calculated)
16. Technician enters additional costs (optional):
    - External services
    - Equipment rental
    - Other expenses
17. System calculates total repair cost:
    - Parts cost (sum of all parts)
    - Labor cost
    - Additional costs
    - Total = Parts + Labor + Additional

**Part 4: Completion**
18. Technician adds completion notes:
    - What was done
    - Root cause identified
    - Recommendations
19. Technician takes "after" photos (optional)
20. Technician sets repair status:
    - Completed
    - Needs follow-up
    - Escalated
21. Technician records end time (auto-captured)
22. System validates all required fields
23. Technician taps "Submit"
24. System performs final validation
25. System saves repair to local database
26. System updates parts inventory:
    - Deducts used quantities
    - Triggers low stock alerts if needed
27. System updates asset status
28. System queues repair for sync
29. System shows success message
30. System returns to dashboard
31. **Success:** Repair logged, inventory updated, ready to sync

**Alternative Flows:**
- **A1:** Part not in inventory
  - System shows "Part not available"
  - Technician can:
    - Request emergency order
    - Use alternative part
    - Mark repair as pending parts
- **A2:** Need supervisor approval
  - Technician marks repair as "Needs Approval"
  - System notifies supervisor
  - Supervisor reviews and approves/rejects
  - Technician receives notification
  - Can proceed or revise
- **A3:** Equipment still not working
  - Technician marks status as "Needs Follow-up"
  - Adds notes about remaining issues
  - System creates follow-up work order
  - Assigns to same or different technician
- **A4:** Offline mode
  - All data saved locally
  - System queues for sync
  - Shows "Will sync when online"
  - Syncs automatically when connection restored

**Error Handling:**
- Required field missing → Show inline error, cannot proceed
- Invalid quantity → Show error, must be positive number
- Photo upload fails → Save locally, retry later
- Network error during submit → Save locally, queue for sync
- Duplicate repair → Warn user, allow proceed or cancel

**Validation Rules:**
- Asset: Required
- Description: Required, min 10 characters
- Parts: At least one part or "No parts used"
- Labor hours: Required, must be > 0
- Status: Required
- Photos: Optional but recommended

---

### Flow 4: Schedule Preventive Maintenance

**Actors:** Maintenance Manager  
**Preconditions:** User has manager role, assets exist in system  
**Success Criteria:** Maintenance task scheduled, technician notified

**Steps:**

**Part 1: Task Creation**
1. Manager opens app
2. Manager navigates to Maintenance → Schedule Task
3. System shows ScheduleMaintenanceTask screen
4. Manager selects asset:
   - Search by name, type, or location
   - Filter by department
   - Select from list
5. System loads asset details
6. System shows recommended maintenance based on:
   - Asset type
   - Last maintenance date
   - Manufacturer recommendations
   - Historical patterns

**Part 2: Task Configuration**
7. Manager enters task details:
   - Task title (e.g., "Monthly Lubrication")
   - Maintenance type:
     - Preventive
     - Predictive
     - Condition-based
   - Description and instructions
   - Estimated duration
8. Manager sets schedule:
   - Start date
   - Recurrence pattern:
     - One-time
     - Daily
     - Weekly (select days)
     - Monthly (select date)
     - Quarterly
     - Annually
     - Custom interval
   - End date (optional)
   - Number of occurrences (optional)
9. Manager sets priority:
   - Low (routine)
   - Medium (important)
   - High (critical)
   - Critical (safety-related)

**Part 3: Assignment**
10. Manager assigns technician:
    - View available technicians
    - Check technician schedule
    - See technician skills/certifications
    - Select technician
11. System checks for scheduling conflicts
12. If conflict exists:
    - System shows warning
    - Manager can:
      - Choose different time
      - Assign different technician
      - Override conflict
13. Manager adds checklist items (optional):
    - Inspection points
    - Required measurements
    - Safety checks
14. Manager attaches documents (optional):
    - Equipment manual
    - Safety procedures
    - Previous reports

**Part 4: Parts Planning**
15. Manager specifies required parts:
    - Search and select parts
    - Enter estimated quantities
    - System checks availability
    - System can reserve parts
16. If parts not available:
    - System shows warning
    - Manager can:
      - Order parts
      - Reschedule task
      - Proceed without reservation

**Part 5: Notifications**
17. Manager sets notification preferences:
    - Notify technician when:
      - Task assigned (immediate)
      - 24 hours before due
      - On due date
    - Notify manager when:
      - Task completed
      - Task overdue
      - Issues reported
18. Manager reviews all details
19. Manager taps "Schedule Task"
20. System validates all fields
21. System creates maintenance task
22. System saves to database
23. System sends notification to technician
24. System adds task to calendar
25. If recurring, system creates series
26. System shows success message
27. **Success:** Task scheduled, technician notified

**Alternative Flows:**
- **A1:** Technician not available
  - System suggests alternative technicians
  - Manager selects alternative
  - System notifies selected technician
- **A2:** Asset already has scheduled maintenance
  - System shows warning: "Maintenance already scheduled"
  - Manager can:
    - View existing schedule
    - Reschedule existing
    - Add additional task
- **A3:** Recurring task conflicts with production
  - System shows production calendar
  - Manager adjusts schedule to avoid conflicts
  - System saves adjusted schedule
- **A4:** Need multiple technicians
  - Manager adds additional technicians
  - System creates team assignment
  - All technicians notified

**Error Handling:**
- Past date selected → Show error, must be future date
- No technician selected → Show error, assignment required
- Conflicting schedules → Show warning, allow override
- Network error → Save locally, sync when online

---

### Flow 5: Check Inventory and Reorder Parts

**Actors:** Inventory Manager  
**Preconditions:** User has inventory manager role  
**Success Criteria:** Low stock identified, reorder initiated

**Steps:**

**Part 1: Inventory Review**
1. Inventory manager opens app
2. Manager navigates to Inventory → Parts Dashboard
3. System shows PartsInventoryDashboard
4. System displays:
   - Total parts count
   - Low stock alerts (red badges)
   - Out of stock items
   - Recent activity
   - Inventory value
5. Manager reviews low stock alerts
6. System highlights parts below reorder level in red
7. Manager taps on low stock part
8. System shows part details:
   - Current quantity
   - Reorder level
   - Usage trend (chart)
   - Last reorder date
   - Supplier information
   - Lead time

**Part 2: Usage Analysis**
9. Manager taps "View Usage History"
10. System shows PartsUsageTracker
11. System displays:
    - Usage over time (chart)
    - Average monthly consumption
    - Peak usage periods
    - Parts used by asset
    - Parts used by technician
12. Manager analyzes trends:
    - Identifies seasonal patterns
    - Spots unusual consumption
    - Forecasts future needs
13. Manager calculates reorder quantity:
    - Based on average consumption
    - Considers lead time
    - Accounts for safety stock
    - System suggests optimal quantity

**Part 3: Supplier Selection**
14. Manager navigates to Suppliers
15. System shows SupplierManagement screen
16. Manager reviews suppliers for this part:
    - Supplier name and contact
    - Last order date
    - Average lead time
    - Price history
    - Reliability rating
17. Manager selects best supplier based on:
    - Price
    - Lead time
    - Reliability
    - Current relationship
18. Manager taps "Contact Supplier"
19. System shows supplier contact options:
    - Email
    - Phone
    - Portal link (if integrated)

**Part 4: Purchase Order Creation**
20. Manager creates purchase requisition:
    - Part details (auto-filled)
    - Quantity to order
    - Supplier (selected)
    - Expected delivery date
    - Unit price
    - Total cost
21. Manager adds multiple parts to same order
22. System calculates order total
23. Manager adds notes (optional):
    - Urgency
    - Special instructions
    - Delivery location
24. Manager reviews order summary
25. Manager taps "Submit for Approval"
26. System routes to appropriate approver based on amount
27. System sends notification to approver
28. Approver reviews and approves/rejects
29. If approved:
    - System sends PO to supplier (if integrated)
    - System updates order status to "Ordered"
    - System sets expected delivery date
30. Manager receives approval notification

**Part 5: Order Tracking**
31. Manager monitors order status
32. System shows order in "Pending Delivery"
33. Manager receives updates:
    - Order confirmed by supplier
    - Order shipped
    - Order in transit
    - Order delivered
34. When parts arrive:
    - Manager navigates to order
    - Manager taps "Receive Order"
    - Manager verifies quantities
    - Manager checks for damage
    - Manager scans barcodes (if available)
    - System updates inventory quantities
    - System closes order
35. System removes low stock alert
36. System notifies technicians of availability
37. **Success:** Parts reordered, inventory replenished

**Alternative Flows:**
- **A1:** Emergency order needed
  - Manager marks as "Urgent"
  - System expedites approval
  - Manager contacts supplier directly
  - Pays premium for fast delivery
- **A2:** Part discontinued
  - System shows "Part discontinued"
  - Manager searches for alternative
  - Manager updates part records
  - Manager notifies technicians
- **A3:** Supplier out of stock
  - Manager contacts alternative supplier
  - Manager adjusts delivery expectations
  - Manager notifies stakeholders of delay
- **A4:** Partial delivery
  - Manager receives available quantity
  - System updates inventory
  - System keeps order open for remainder
  - Manager follows up on backorder

**Error Handling:**
- Quantity validation → Must be positive integer
- Price validation → Must be positive number
- Supplier not selected → Show error
- Approval timeout → Escalate to next level
- Delivery delay → Notify stakeholders

---

*Continued in next section...*
