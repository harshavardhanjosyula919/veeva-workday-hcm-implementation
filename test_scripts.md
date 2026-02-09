# Workday HCM Test Scripts
## User Acceptance Testing (UAT) - Business Systems Analyst

### Test Case 1: New Hire Business Process
**Objective**: Validate end-to-end hire workflow in Workday Core HCM
**Pre-condition**: Manager access, open requisition approved

| Step | Action | Expected Result | Status |
|------|--------|----------------|--------|
| 1 | Manager initiates "Hire" business process | Hire workflow launches with correct approval chain | Pass/Fail |
| 2 | Enter new hire details (Name, DOB, SSN, Address) | Data validates against formatting rules | Pass/Fail |
| 3 | Select Organization (Company &gt; Cost Center &gt; Dept) | Hierarchy displays correctly, selection saves | Pass/Fail |
| 4 | Enter compensation details | Salary within defined range for role/level | Pass/Fail |
| 5 | Submit for HR approval | Approval task routed to HRBP inbox | Pass/Fail |
| 6 | HR completes I-9 verification | E-Verify integration triggers successfully | Pass/Fail |
| 7 | Employee receives onboarding email | Welcome email sent with first-day instructions | Pass/Fail |

**Post-condition**: Employee record active in Workday, ADP integration triggered

---

### Test Case 2: Benefits Life Event (Marriage)
**Objective**: Verify automated benefits enrollment change

| Step | Action | Expected Result | Status |
|------|--------|----------------|--------|
| 1 | Employee reports life event in Workday | "Change Benefits" option available within 30 days | Pass/Fail |
| 2 | Select "Marriage" as event type | Spouse information fields display | Pass/Fail |
| 3 | Enter spouse details and upload marriage certificate | Document attaches to employee record | Pass/Fail |
| 4 | Make medical plan election changes | New coverage effective date calculates correctly | Pass/Fail |
| 5 | Submit changes | Carrier EDI file (834) generates within 24 hours | Pass/Fail |
| 6 | Verify carrier portal | Spouse appears covered in UHC system | Pass/Fail |

---

### Test Case 3: Manager Transfer (Cross-Department Move)
**Objective**: Test transfer business process and security updates

| Step | Action | Expected Result | Status |
|------|--------|----------------|--------|
| 1 | Initiate "Transfer" process | Current manager and new manager approval required | Pass/Fail |
| 2 | Select new cost center (R&D to Engineering) | Org chart updates correctly | Pass/Fail |
| 3 | Update compensation if applicable | Compensation change reason documented | Pass/Fail |
| 4 | Transfer effective date set to next pay period | Date validates against payroll calendar | Pass/Fail |
| 5 | Complete transfer | Employee security roles update (lose R&D access, gain Eng) | Pass/Fail |
| 6 | Verify manager views | Old manager no longer sees employee; new manager does | Pass/Fail |

---

### Test Case 4: Absence Request and Approval
**Objective**: Validate PTO request workflow

| Step | Action | Expected Result | Status |
|------|--------|----------------|--------|
| 1 | Employee submits 5-day PTO request | Balance check passes (has 40+ hours) | Pass/Fail |
| 2 | Manager receives approval notification | Inbox task created with employee details | Pass/Fail |
| 3 | Manager approves request | PTO balance decrements by 40 hours | Pass/Fail |
| 4 | Calendar integration | Outlook calendar blocked for dates | Pass/Fail |
| 5 | Payroll impact | Time off reflected in next pay cycle | Pass/Fail |
| 6 | Manager denial scenario | If denied, balance restored, employee notified | Pass/Fail |

---

### Defect Log Template
| ID | Test Case | Description | Severity | Status | Assigned To |
|----|-----------|-------------|----------|--------|-------------|
| 001 | TC-001 | Hire workflow not routing to correct HRBP | High | Open | Workday Config |
| 002 | TC-002 | Marriage certificate not attaching | Medium | Resolved | Integration |
