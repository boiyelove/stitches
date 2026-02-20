# User Stories Part 2
# Repairs - Maintenance Management System

**Continued from user-stories-part1.md**

---

## Repair Management (US-031 to US-040)

### US-031: Log New Repair
**As a** field technician  
**I want to** log repair details  
**So that** work is documented

**Acceptance Criteria:**
- Given I tap "New Repair"
  When I select asset and enter description
  Then repair is created
- Given I add photos
  When I attach images
  Then they are saved with repair
- Given I record labor hours
  When I save
  Then cost is auto-calculated

**Story Points:** 8  
**Priority:** P0-Critical  
**Dependencies:** US-011

---

### US-032: Record Parts Used in Repair
**As a** field technician  
**I want to** log parts used during repair  
**So that** inventory is updated

**Acceptance Criteria:**
- Given I am logging a repair
  When I add parts used
  Then inventory quantities decrease
- Given a part is out of stock
  When I try to add it
  Then I see "Part not available"
- Given I save repair
  When parts are logged
  Then low stock alerts trigger if needed

**Story Points:** 5  
**Priority:** P0-Critical  
**Dependencies:** US-031

---

### US-033: Track Repair Costs
**As a** maintenance manager  
**I want to** see total repair costs  
**So that** I can manage budget

**Acceptance Criteria:**
- Given I view a repair
  When I check costs
  Then I see parts cost + labor cost + other costs
- Given I view asset details
  When I check repair history
  Then I see total repair costs for that asset
- Given I generate reports
  When I filter by date
  Then I see total repair costs for period

**Story Points:** 3  
**Priority:** P1-High  
**Dependencies:** US-031

---

### US-034: Update Repair Status
**As a** field technician  
**I want to** update repair status  
**So that** progress is tracked

**Acceptance Criteria:**
- Given I start a repair
  When I change status to "In Progress"
  Then manager sees updated status
- Given I complete a repair
  When I mark as "Completed"
  Then asset status updates
- Given repair needs follow-up
  When I mark "Needs Follow-up"
  Then new work order is created

**Story Points:** 3  
**Priority:** P0-Critical  
**Dependencies:** US-031

---

### US-035: Add Repair Notes
**As a** field technician  
**I want to** add detailed notes to repairs  
**So that** I document findings

**Acceptance Criteria:**
- Given I am logging a repair
  When I add notes about root cause
  Then notes are saved
- Given I use voice-to-text
  When I speak notes
  Then they are transcribed
- Given I view repair history
  When I check notes
  Then I see all technician notes

**Story Points:** 3  
**Priority:** P1-High  
**Dependencies:** US-031

---

### US-036: View Repair History
**As a** maintenance manager  
**I want to** see all repairs  
**So that** I can analyze trends

**Acceptance Criteria:**
- Given I navigate to repair history
  When it loads
  Then I see all repairs chronologically
- Given I filter by asset
  When I select an asset
  Then I see only its repairs
- Given I filter by technician
  When I select a technician
  Then I see their repair history

**Story Points:** 3  
**Priority:** P1-High  
**Dependencies:** US-031

---

### US-037: Escalate Repair
**As a** field technician  
**I want to** escalate complex repairs  
**So that** I get help

**Acceptance Criteria:**
- Given I cannot complete a repair
  When I mark as "Escalated"
  Then supervisor is notified
- Given I add escalation notes
  When I save
  Then supervisor sees my notes
- Given supervisor reviews
  When they respond
  Then I receive notification

**Story Points:** 5  
**Priority:** P1-High  
**Dependencies:** US-031

---

### US-038: Approve Repair Costs
**As a** maintenance manager  
**I want to** approve high-cost repairs  
**So that** budget is controlled

**Acceptance Criteria:**
- Given a repair exceeds $1000
  When technician submits
  Then I receive approval request
- Given I review the repair
  When I approve
  Then technician can proceed
- Given I reject
  When I provide reason
  Then technician is notified

**Story Points:** 5  
**Priority:** P2-Medium  
**Dependencies:** US-033

---

### US-039: Attach Photos to Repair
**As a** field technician  
**I want to** attach before/after photos  
**So that** I document the repair visually

**Acceptance Criteria:**
- Given I am logging a repair
  When I tap camera icon
  Then I can take photos
- Given I take multiple photos
  When I save
  Then all photos are attached
- Given I view repair history
  When I check photos
  Then I see all attached images

**Story Points:** 5  
**Priority:** P2-Medium  
**Dependencies:** US-031

---

### US-040: Generate Repair Report
**As a** maintenance manager  
**I want to** generate repair reports  
**So that** I can present to management

**Acceptance Criteria:**
- Given I select date range
  When I generate report
  Then I see all repairs in that period
- Given I export report
  When I download
  Then I receive PDF or CSV
- Given I view report
  When I analyze
  Then I see costs, frequency, and trends

**Story Points:** 5  
**Priority:** P1-High  
**Dependencies:** US-036

---

## Inventory Management (US-041 to US-055)

### US-041: View Parts Inventory
**As a** inventory manager  
**I want to** see all parts in stock  
**So that** I know what's available

**Acceptance Criteria:**
- Given I navigate to inventory
  When it loads
  Then I see all parts with quantities
- Given I see low stock items
  When I view list
  Then they are highlighted in red
- Given I tap a part
  When I view details
  Then I see full part information

**Story Points:** 3  
**Priority:** P0-Critical  
**Dependencies:** US-002

---

### US-042: Add New Part
**As a** inventory manager  
**I want to** add new parts to inventory  
**So that** they can be tracked

**Acceptance Criteria:**
- Given I tap "Add Part"
  When I enter part details
  Then part is created
- Given I set reorder level
  When I save
  Then alerts trigger at that level
- Given I link to supplier
  When I save
  Then supplier info is associated

**Story Points:** 5  
**Priority:** P0-Critical  
**Dependencies:** US-041

---

### US-043: Update Part Quantity
**As a** inventory manager  
**I want to** adjust part quantities  
**So that** inventory is accurate

**Acceptance Criteria:**
- Given I receive new parts
  When I update quantity
  Then stock level increases
- Given parts are used
  When technician logs repair
  Then quantity decreases automatically
- Given I do cycle count
  When I adjust quantity
  Then system records adjustment

**Story Points:** 3  
**Priority:** P0-Critical  
**Dependencies:** US-042

---

### US-044: Set Reorder Levels
**As a** inventory manager  
**I want to** set reorder points for parts  
**So that** I'm alerted before stockouts

**Acceptance Criteria:**
- Given I edit a part
  When I set reorder level to 10
  Then alert triggers when quantity ≤ 10
- Given quantity drops below reorder level
  When I check alerts
  Then I see low stock notification
- Given I adjust reorder level
  When I save
  Then new level takes effect immediately

**Story Points:** 3  
**Priority:** P1-High  
**Dependencies:** US-042

---

### US-045: Search Parts
**As a** field technician  
**I want to** search for parts by name or SKU  
**So that** I can find what I need quickly

**Acceptance Criteria:**
- Given I am on parts list
  When I type in search
  Then results filter in real-time
- Given I search by SKU
  When I enter partial SKU
  Then matching parts are shown
- Given no parts match
  When I search
  Then I see "No parts found"

**Story Points:** 3  
**Priority:** P1-High  
**Dependencies:** US-041

---

### US-046: Track Parts Usage
**As a** inventory manager  
**I want to** see parts consumption history  
**So that** I can forecast needs

**Acceptance Criteria:**
- Given I view a part
  When I check usage history
  Then I see all times it was used
- Given I view usage trends
  When I check analytics
  Then I see consumption over time
- Given I identify high-usage parts
  When I sort by usage
  Then most-used parts appear first

**Story Points:** 5  
**Priority:** P1-High  
**Dependencies:** US-043

---

### US-047: Manage Suppliers
**As a** inventory manager  
**I want to** maintain supplier information  
**So that** I can order parts

**Acceptance Criteria:**
- Given I navigate to suppliers
  When I view list
  Then I see all suppliers
- Given I add a supplier
  When I enter contact details
  Then supplier is saved
- Given I link parts to supplier
  When I save
  Then I can order from that supplier

**Story Points:** 5  
**Priority:** P1-High  
**Dependencies:** US-042

---

### US-048: Generate Purchase Orders
**As a** inventory manager  
**I want to** create purchase orders  
**So that** I can reorder parts

**Acceptance Criteria:**
- Given I have low stock parts
  When I create PO
  Then all low stock parts are included
- Given I select supplier
  When I generate PO
  Then it's formatted for that supplier
- Given I submit PO
  When I send
  Then supplier receives order

**Story Points:** 8  
**Priority:** P1-High  
**Dependencies:** US-047

---

### US-049: Receive Parts
**As a** inventory manager  
**I want to** log received shipments  
**So that** inventory is updated

**Acceptance Criteria:**
- Given parts arrive
  When I scan barcode
  Then quantity updates automatically
- Given I verify quantities
  When I confirm receipt
  Then PO is marked complete
- Given there's a discrepancy
  When I note it
  Then supplier is notified

**Story Points:** 5  
**Priority:** P1-High  
**Dependencies:** US-048

---

### US-050: Track Part Locations
**As a** inventory manager  
**I want to** record where parts are stored  
**So that** they can be found easily

**Acceptance Criteria:**
- Given I add a part
  When I set location (e.g., "Shelf A-12")
  Then location is saved
- Given technician searches for part
  When they view details
  Then they see storage location
- Given I move parts
  When I update location
  Then new location is reflected

**Story Points:** 3  
**Priority:** P2-Medium  
**Dependencies:** US-042

---

### US-051: Low Stock Alerts
**As a** inventory manager  
**I want to** receive alerts for low stock  
**So that** I can reorder before stockout

**Acceptance Criteria:**
- Given part quantity ≤ reorder level
  When I open app
  Then I see low stock badge
- Given I have multiple low stock items
  When I view alerts
  Then they are sorted by criticality
- Given I reorder a part
  When quantity increases
  Then alert is cleared

**Story Points:** 3  
**Priority:** P0-Critical  
**Dependencies:** US-044

---

### US-052: Parts Categories
**As a** inventory manager  
**I want to** organize parts by category  
**So that** they are easier to manage

**Acceptance Criteria:**
- Given I create a part
  When I assign category (e.g., "Filters")
  Then part is categorized
- Given I filter by category
  When I select "Bearings"
  Then only bearing parts are shown
- Given I view inventory summary
  When I check by category
  Then I see totals per category

**Story Points:** 3  
**Priority:** P2-Medium  
**Dependencies:** US-042

---

### US-053: Inventory Valuation
**As a** inventory manager  
**I want to** see total inventory value  
**So that** I can report to finance

**Acceptance Criteria:**
- Given I view inventory dashboard
  When I check valuation
  Then I see total value (quantity × unit cost)
- Given I filter by category
  When I check value
  Then I see value for that category
- Given I export report
  When I download
  Then I see detailed valuation

**Story Points:** 3  
**Priority:** P2-Medium  
**Dependencies:** US-042

---

### US-054: Cycle Counting
**As a** inventory manager  
**I want to** perform cycle counts  
**So that** inventory accuracy is maintained

**Acceptance Criteria:**
- Given I start cycle count
  When I select parts to count
  Then count session begins
- Given I count physical inventory
  When I enter actual quantity
  Then system compares to recorded quantity
- Given there's a discrepancy
  When I adjust
  Then adjustment is logged with reason

**Story Points:** 5  
**Priority:** P1-High  
**Dependencies:** US-043

---

### US-055: Parts Reservation
**As a** maintenance manager  
**I want to** reserve parts for scheduled maintenance  
**So that** they're available when needed

**Acceptance Criteria:**
- Given I schedule maintenance
  When I specify required parts
  Then parts are reserved
- Given parts are reserved
  When I view inventory
  Then I see "Available" vs "Reserved" quantities
- Given maintenance is completed
  When parts are used
  Then reservation is cleared

**Story Points:** 5  
**Priority:** P2-Medium  
**Dependencies:** US-043

---

*Continued in user-stories-part3.md...*
