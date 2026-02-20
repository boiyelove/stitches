# User Stories & Acceptance Criteria
# Repairs - Maintenance Management System

**Version:** 2.0  
**Date:** February 1, 2026  
**Reference:** product-requirements-document.md

---

## Table of Contents
1. [Authentication & User Management Stories](#authentication--user-management)
2. [Asset Management Stories](#asset-management)
3. [Maintenance Management Stories](#maintenance-management)
4. [Repair Management Stories](#repair-management)
5. [Inventory Management Stories](#inventory-management)
6. [Reporting & Analytics Stories](#reporting--analytics)
7. [Search & Filtering Stories](#search--filtering)
8. [Data Management Stories](#data-management)
9. [Offline Support Stories](#offline-support)
10. [Notifications Stories](#notifications)
11. [Settings Stories](#settings)

---

## Story Format

**Template:**
```
US-XXX: [Title]
As a [persona]
I want to [action]
So that [benefit]

Acceptance Criteria:
- Given [context]
  When [action]
  Then [expected result]

Story Points: [1, 2, 3, 5, 8, 13]
Priority: [P0-Critical, P1-High, P2-Medium, P3-Low]
Dependencies: [US-XXX, US-XXX]
```

---

## Authentication & User Management

### US-001: User Registration
**As a** new user  
**I want to** register for an account  
**So that** I can access the maintenance management system

**Acceptance Criteria:**
- Given I am on the registration screen
  When I enter valid email, password, and required information
  Then my account is created and I receive a verification email
- Given I enter an email that already exists
  When I try to register
  Then I see an error message "Email already in use"
- Given I enter a weak password
  When I try to register
  Then I see password strength requirements
- Given I complete registration
  When I verify my email
  Then my account is activated and I can log in

**Story Points:** 5  
**Priority:** P0-Critical  
**Dependencies:** None

---

### US-002: User Login
**As a** registered user  
**I want to** log in to my account  
**So that** I can access my personalized dashboard

**Acceptance Criteria:**
- Given I have valid credentials
  When I enter email and password and tap Login
  Then I am authenticated and redirected to my dashboard
- Given I enter invalid credentials
  When I tap Login
  Then I see error "Invalid email or password"
- Given I fail login 5 times
  When I try to login again
  Then my account is locked for 15 minutes
- Given I am offline
  When I enter cached credentials
  Then I can access the app in offline mode

**Story Points:** 3  
**Priority:** P0-Critical  
**Dependencies:** US-001

---

### US-003: Password Recovery
**As a** user who forgot my password  
**I want to** reset my password  
**So that** I can regain access to my account

**Acceptance Criteria:**
- Given I tap "Forgot Password"
  When I enter my email address
  Then I receive a password reset link
- Given I click the reset link
  When I enter a new password
  Then my password is updated
- Given the reset link is expired
  When I try to use it
  Then I see "Link expired, request a new one"

**Story Points:** 3  
**Priority:** P1-High  
**Dependencies:** US-002

---

### US-004: User Profile Management
**As a** logged-in user  
**I want to** update my profile information  
**So that** my details are current

**Acceptance Criteria:**
- Given I am on my profile page
  When I update my name, phone, or department
  Then my changes are saved
- Given I upload a profile photo
  When I save changes
  Then my photo is displayed throughout the app
- Given I change my email
  When I save
  Then I receive a verification email for the new address

**Story Points:** 3  
**Priority:** P2-Medium  
**Dependencies:** US-002

---

### US-005: Role-Based Access Control
**As a** system administrator  
**I want to** assign roles to users  
**So that** they have appropriate permissions

**Acceptance Criteria:**
- Given I am an admin
  When I assign a role to a user
  Then the user has permissions for that role
- Given a user has Technician role
  When they log in
  Then they can log repairs but cannot manage users
- Given a user has Manager role
  When they log in
  Then they can view reports and manage technicians
- Given a user has Admin role
  When they log in
  Then they have full system access

**Story Points:** 8  
**Priority:** P0-Critical  
**Dependencies:** US-002

---

### US-006: User Management Dashboard
**As a** system administrator  
**I want to** view all users in the system  
**So that** I can manage user accounts

**Acceptance Criteria:**
- Given I am an admin
  When I navigate to User Management
  Then I see a list of all users with their roles and status
- Given I select a user
  When I view their details
  Then I see their activity history and assigned tasks
- Given I need to deactivate a user
  When I change their status to inactive
  Then they cannot log in

**Story Points:** 5  
**Priority:** P1-High  
**Dependencies:** US-005

---

### US-007: Add New User
**As a** system administrator  
**I want to** create new user accounts  
**So that** new team members can access the system

**Acceptance Criteria:**
- Given I am on Add User screen
  When I enter user details and assign a role
  Then the user account is created
- Given I create a user
  When I save
  Then the user receives a welcome email with login instructions
- Given I try to create a user with existing email
  When I save
  Then I see error "Email already exists"

**Story Points:** 3  
**Priority:** P1-High  
**Dependencies:** US-005

---

### US-008: Team Management
**As a** maintenance manager  
**I want to** organize users into teams  
**So that** I can assign work to teams

**Acceptance Criteria:**
- Given I am a manager
  When I create a team and add members
  Then the team is saved with all members
- Given I have teams
  When I assign a work order to a team
  Then all team members are notified
- Given I view a team
  When I check team performance
  Then I see aggregated metrics for the team

**Story Points:** 5  
**Priority:** P2-Medium  
**Dependencies:** US-006

---

### US-009: User Activity Log
**As a** system administrator  
**I want to** view user activity logs  
**So that** I can audit system usage

**Acceptance Criteria:**
- Given I am an admin
  When I view activity logs
  Then I see all user actions with timestamps
- Given I need to investigate an issue
  When I filter logs by user or date
  Then I see relevant activity
- Given I export logs
  When I download
  Then I receive a CSV file with all log data

**Story Points:** 5  
**Priority:** P2-Medium  
**Dependencies:** US-006

---

### US-010: Role Management
**As a** system administrator  
**I want to** define custom roles and permissions  
**So that** I can control access granularly

**Acceptance Criteria:**
- Given I am an admin
  When I create a custom role
  Then I can assign specific permissions
- Given I have custom roles
  When I assign a role to a user
  Then they have only the assigned permissions
- Given I modify a role
  When I save changes
  Then all users with that role are updated

**Story Points:** 8  
**Priority:** P2-Medium  
**Dependencies:** US-005

---

## Asset Management

### US-011: View Asset List
**As a** field technician  
**I want to** view a list of all assets  
**So that** I can find equipment I need to work on

**Acceptance Criteria:**
- Given I navigate to Assets
  When the list loads
  Then I see all assets with name, type, and status
- Given I have many assets
  When I scroll
  Then more assets load (pagination)
- Given I tap an asset
  When I view details
  Then I see complete asset information

**Story Points:** 3  
**Priority:** P0-Critical  
**Dependencies:** US-002

---

### US-012: Search Assets
**As a** field technician  
**I want to** search for assets by name or serial number  
**So that** I can quickly find specific equipment

**Acceptance Criteria:**
- Given I am on asset list
  When I type in search box
  Then results filter in real-time
- Given I search by serial number
  When I enter partial number
  Then matching assets are shown
- Given no assets match
  When I search
  Then I see "No assets found"

**Story Points:** 3  
**Priority:** P1-High  
**Dependencies:** US-011

---

### US-013: Filter Assets
**As a** maintenance manager  
**I want to** filter assets by status, type, or location  
**So that** I can focus on specific equipment

**Acceptance Criteria:**
- Given I tap filter icon
  When I select status "Maintenance"
  Then only assets in maintenance are shown
- Given I apply multiple filters
  When I select type and location
  Then assets matching all criteria are shown
- Given I clear filters
  When I tap "Clear All"
  Then all assets are shown again

**Story Points:** 3  
**Priority:** P1-High  
**Dependencies:** US-011

---

### US-014: Add New Asset
**As a** maintenance manager  
**I want to** register new equipment in the system  
**So that** it can be tracked and maintained

**Acceptance Criteria:**
- Given I am on Add Asset screen
  When I enter required fields (name, type, status)
  Then the asset is created
- Given I enter optional fields
  When I save
  Then all information is stored
- Given I try to save without required fields
  When I tap Save
  Then I see validation errors

**Story Points:** 5  
**Priority:** P0-Critical  
**Dependencies:** US-011

---

### US-015: Edit Asset Details
**As a** maintenance manager  
**I want to** update asset information  
**So that** records stay current

**Acceptance Criteria:**
- Given I view an asset
  When I tap Edit and modify fields
  Then changes are saved
- Given I change asset status
  When I save
  Then the new status is reflected everywhere
- Given I update location
  When I save
  Then technicians see the new location

**Story Points:** 3  
**Priority:** P1-High  
**Dependencies:** US-014

---

### US-016: View Asset Details
**As a** field technician  
**I want to** view complete asset information  
**So that** I understand the equipment I'm working on

**Acceptance Criteria:**
- Given I tap an asset
  When details load
  Then I see name, type, status, location, purchase date, warranty
- Given I scroll down
  When I view more
  Then I see maintenance history and repair records
- Given I need specifications
  When I check details
  Then I see manufacturer, model, serial number

**Story Points:** 3  
**Priority:** P1-High  
**Dependencies:** US-011

---

### US-017: View Asset Maintenance History
**As a** field technician  
**I want to** see past maintenance on an asset  
**So that** I understand its service history

**Acceptance Criteria:**
- Given I view asset details
  When I scroll to maintenance history
  Then I see all past maintenance tasks chronologically
- Given I tap a maintenance record
  When I view details
  Then I see what was done, by whom, and when
- Given there's no history
  When I check
  Then I see "No maintenance history"

**Story Points:** 3  
**Priority:** P1-High  
**Dependencies:** US-016

---

### US-018: View Asset Repair History
**As a** maintenance manager  
**I want to** see all repairs performed on an asset  
**So that** I can identify problematic equipment

**Acceptance Criteria:**
- Given I view asset details
  When I check repair history
  Then I see all repairs with dates and costs
- Given I analyze repairs
  When I view summary
  Then I see total repair cost and frequency
- Given an asset has many repairs
  When I review history
  Then I can identify it as high-maintenance

**Story Points:** 3  
**Priority:** P1-High  
**Dependencies:** US-016

---

### US-019: Delete Asset
**As a** system administrator  
**I want to** remove assets from the system  
**So that** retired equipment is not tracked

**Acceptance Criteria:**
- Given I have admin rights
  When I delete an asset
  Then I see confirmation dialog
- Given I confirm deletion
  When I proceed
  Then the asset is marked as deleted (soft delete)
- Given an asset has active maintenance
  When I try to delete
  Then I see warning about active tasks

**Story Points:** 3  
**Priority:** P2-Medium  
**Dependencies:** US-015

---

### US-020: Asset Status Management
**As a** maintenance manager  
**I want to** change asset status  
**So that** I can track equipment lifecycle

**Acceptance Criteria:**
- Given I view an asset
  When I change status to "Maintenance"
  Then it's marked unavailable for production
- Given I change status to "Retired"
  When I save
  Then it no longer appears in active asset lists
- Given I change status to "Active"
  When I save
  Then it's available for use

**Story Points:** 2  
**Priority:** P1-High  
**Dependencies:** US-015

---

## Maintenance Management

### US-021: View Maintenance Dashboard
**As a** maintenance manager  
**I want to** see an overview of maintenance activities  
**So that** I can monitor operations

**Acceptance Criteria:**
- Given I log in as manager
  When dashboard loads
  Then I see critical alerts and recent repairs
- Given there are overdue tasks
  When I view dashboard
  Then they are highlighted in red
- Given I pull to refresh
  When I release
  Then data updates

**Story Points:** 5  
**Priority:** P0-Critical  
**Dependencies:** US-002

---

### US-022: Schedule Maintenance Task
**As a** maintenance manager  
**I want to** schedule preventive maintenance  
**So that** equipment is serviced regularly

**Acceptance Criteria:**
- Given I am on Schedule Task screen
  When I select asset, date, and technician
  Then task is created
- Given I set recurrence
  When I save
  Then future tasks are auto-generated
- Given I assign a technician
  When I save
  Then they receive notification

**Story Points:** 8  
**Priority:** P0-Critical  
**Dependencies:** US-021

---

### US-023: View Maintenance Calendar
**As a** maintenance manager  
**I want to** see scheduled maintenance in calendar view  
**So that** I can visualize workload

**Acceptance Criteria:**
- Given I open calendar
  When it loads
  Then I see all scheduled tasks by date
- Given I tap a date
  When I view
  Then I see all tasks for that day
- Given I switch views
  When I select month/week/day
  Then calendar adjusts

**Story Points:** 5  
**Priority:** P1-High  
**Dependencies:** US-022

---

### US-024: Assign Maintenance Task
**As a** maintenance manager  
**I want to** assign tasks to technicians  
**So that** work is distributed

**Acceptance Criteria:**
- Given I create a task
  When I select a technician
  Then they are assigned
- Given I check technician availability
  When I view schedule
  Then I see their current workload
- Given I reassign a task
  When I change technician
  Then both old and new technician are notified

**Story Points:** 5  
**Priority:** P0-Critical  
**Dependencies:** US-022

---

### US-025: Complete Maintenance Task
**As a** field technician  
**I want to** mark tasks as complete  
**So that** my work is recorded

**Acceptance Criteria:**
- Given I finish a task
  When I mark it complete
  Then status changes to "Completed"
- Given I add completion notes
  When I save
  Then notes are stored with task
- Given I complete a task
  When I save
  Then manager is notified

**Story Points:** 3  
**Priority:** P0-Critical  
**Dependencies:** US-024

---

### US-026: View Maintenance History
**As a** maintenance manager  
**I want to** see all completed maintenance  
**So that** I can review past work

**Acceptance Criteria:**
- Given I navigate to history
  When it loads
  Then I see all completed tasks
- Given I filter by date range
  When I apply filter
  Then only tasks in range are shown
- Given I search by asset
  When I enter asset name
  Then related tasks are shown

**Story Points:** 3  
**Priority:** P1-High  
**Dependencies:** US-025

---

### US-027: Maintenance Alerts
**As a** maintenance manager  
**I want to** see critical maintenance alerts  
**So that** I can address urgent issues

**Acceptance Criteria:**
- Given there are overdue tasks
  When I view alerts
  Then they are shown with red badges
- Given a task is due soon
  When I check alerts
  Then I see "Due in 24 hours" warning
- Given I tap an alert
  When I view details
  Then I see the full task information

**Story Points:** 3  
**Priority:** P1-High  
**Dependencies:** US-021

---

### US-028: Recurring Maintenance
**As a** maintenance manager  
**I want to** set up recurring maintenance schedules  
**So that** preventive maintenance happens automatically

**Acceptance Criteria:**
- Given I create a task
  When I set recurrence to "Monthly"
  Then tasks are created for next 12 months
- Given I modify a recurring task
  When I save
  Then I can choose to update all future occurrences
- Given I delete a recurring task
  When I confirm
  Then I can delete just one or all future occurrences

**Story Points:** 8  
**Priority:** P1-High  
**Dependencies:** US-022

---

### US-029: Maintenance Task Priority
**As a** maintenance manager  
**I want to** set task priorities  
**So that** critical work is done first

**Acceptance Criteria:**
- Given I create a task
  When I set priority to "Critical"
  Then it appears at top of technician's list
- Given I have multiple tasks
  When I sort by priority
  Then they are ordered: Critical, High, Medium, Low
- Given a task is critical
  When assigned
  Then technician receives urgent notification

**Story Points:** 3  
**Priority:** P1-High  
**Dependencies:** US-022

---

### US-030: Maintenance Checklist
**As a** field technician  
**I want to** follow a checklist during maintenance  
**So that** I don't miss any steps

**Acceptance Criteria:**
- Given a task has a checklist
  When I view task
  Then I see all checklist items
- Given I complete an item
  When I check it off
  Then progress is saved
- Given I complete all items
  When I finish
  Then task can be marked complete

**Story Points:** 5  
**Priority:** P2-Medium  
**Dependencies:** US-024

---

*Continued in user-stories-part2.md...*
