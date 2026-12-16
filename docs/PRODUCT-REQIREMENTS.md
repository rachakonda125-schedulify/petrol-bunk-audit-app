# Petrol Bunk Audit App – Product Requirements

## 1. Project Overview

A mobile application for petrol bunk operations, daily sales monitoring, stock verification, cash reconciliation, staff accountability and audit reporting.

The first implementation will be tested at Butchibabu Filling Station, Ethakota, Andhra Pradesh.

The product should eventually support multiple petrol bunks through separate business accounts.

## 2. Initial Petrol Bunk Configuration

- Business: Butchibabu Filling Station
- Fuel types: Petrol (MS) and Diesel (HSD)
- Total nozzles: 8
- Front side: 4 nozzles
- Back side: 4 nozzles
- Staff: 2 salespersons per shift
- Shifts: Configurable by administrator
- Currency: INR
- Time zone: Asia/Kolkata

All configurations must be editable.

## 3. Main Application Modules

### A. Dashboard
- Today's petrol sales
- Today's diesel sales
- Total sales value
- Cash collected
- Digital payments received
- Stock alerts
- Pending audit tasks
- Shift status

### B. Nozzle Reading Audit
For each nozzle, record:
- Nozzle identification
- Fuel type
- Opening meter reading
- Closing meter reading
- Difference in litres
- Fuel selling price
- Calculated sales value
- Staff responsible
- Date and shift

Formula:
Sales litres = Closing reading - Opening reading

Sales value = Sales litres × Selling price

### C. Tank Stock Audit
- Tank identification
- Fuel type
- Opening stock
- Fuel received
- Closing stock
- Physical dip reading
- Calculated stock
- Stock variation
- Remarks

The system must distinguish measured stock from calculated book stock.

### D. Fuel Receipt Register
- Delivery date and time
- Fuel type
- Supplier / oil company
- Invoice number
- Quantity received
- Tank allocated
- Invoice photograph

### E. Cash Reconciliation
- Total sales
- Cash sales
- Cash counted
- Cash shortage or excess
- Expense deductions
- Cash deposited
- Difference requiring explanation

### F. Digital Payment Reconciliation
- UPI collections
- PhonePe collections
- Card collections
- Other digital payments
- Settlement received
- Settlement pending
- Transaction reference
- Difference and remarks

Never treat a payment as settled merely because it was collected.

### G. Density Testing Register
- Fuel type
- Date and time
- Temperature
- Observed density
- Reference temperature
- Staff member
- Remarks
- Test photograph

### H. Water and Safety Inspection
- Tank water check
- Water level observation
- Leakage inspection
- Fire safety equipment inspection
- Housekeeping
- Photograph and remarks

### I. Staff and Shift Management
- Staff profiles
- Shift allocation
- Attendance
- Nozzle responsibility
- Shift handover
- Audit approval

### J. Expense Register
- Expense category
- Amount
- Date
- Payment method
- Description
- Receipt photograph

### K. Audit Reports
- Daily report
- Shift report
- Nozzle-wise report
- Fuel-wise report
- Stock variation report
- Cash reconciliation report
- Digital payment report
- Monthly summary

Allow PDF and spreadsheet exports.

## 4. User Roles

### Owner / Administrator
Full access to business settings, reports and approvals.

### Manager
Daily operations, staff allocation, verification and reports.

### Salesperson
Assigned shift entries and readings.

### Auditor
Read-only access to records and audit observations.

## 5. Important Business Rules

- Do not silently overwrite submitted readings.
- Record who created or modified every entry.
- Maintain timestamps for all audit records.
- Require reasons for corrections.
- Highlight unusual stock and cash differences.
- Keep an audit history.
- Prevent duplicate shift submissions.
- Support offline entry and later synchronisation.
- Back up business data securely.

## 6. Technology Direction

- Initial mobile framework: Flutter
- Programming language: Dart
- Backend: To be selected after MVP requirements are finalised.
- Database: Structured relational data preferred.
- Authentication: Role-based access.
- Architecture: Multi-business capable.

## 7. MVP Development Priorities

Version 1:
1. Login and business profile
2. Dashboard
3. Nozzle opening and closing readings
4. Sales calculation
5. Shift-wise cash reconciliation
6. Daily audit report

Version 2:
1. Tank stock management
2. Fuel receipt register
3. Digital payment reconciliation
4. Staff management
5. Expenses and density records

Version 3:
1. Advanced analytics
2. Multi-pump subscriptions
3. Cloud backup and synchronisation
4. PDF and Excel reports
5. Advanced audit alerts

## 8. Important Scope Boundary

This application is an operational monitoring and internal audit tool.

It must not claim to replace statutory records, certified measuring instruments, oil-company systems or legally required inspections.


15. Fuel Price Management

- Fuel prices must be entered and updated manually.
- The application must support separate prices for Petrol (MS) and Diesel (HSD).
- Owner and authorised Manager can change fuel prices.
- Employees can view current fuel prices but cannot edit them.
- Every price update must record:
  - Previous price
  - New price
  - Fuel type
  - Effective date and time
  - User who made the change
- Maintain complete historical price records.
- Never overwrite previous price records.
- Sales calculations must use the price applicable at the time of the sale.
- If a price changes during a duty period, sales must be recorded separately for each applicable price period.

16. Nozzle Reading and Duty Handover

- Nozzle quantity must be configurable during initial setup.
- Users must be able to add additional nozzles later.
- Each nozzle must have a unique ID and assigned fuel type.
- Opening meter reading must automatically carry forward from the previous duty's closing reading.
- The outgoing employee's closing reading becomes the incoming employee's opening reading.
- The system must support 24-hour duty arrangements without assuming fixed shift durations or overlapping duties.
- Record employee name, duty start time and duty end time.
- Gross litres = Closing reading - Opening reading.
- Net sale litres = Gross litres - Testing litres.
- Sales value must be calculated using the applicable fuel price.
- Any correction to a submitted meter reading must require authorised approval, a reason and an audit record.

17. Access Permissions

- Owner: Full access to business settings, fuel prices, reports and user permissions.
- Manager: Access according to owner-granted permissions, including authorised fuel price updates.
- Employee: Enter assigned readings and operational data; view permitted information.
- Sensitive changes must be protected by authentication or an authorised PIN.
- Record who made each sensitive change, along with date and time.

18. Price and Audit History

- Maintain a permanent history of fuel price changes.
- Maintain an audit trail for meter reading corrections, approvals and other sensitive changes.
- Previous daily reports must retain their original recorded values.
- Historical reports must not change when current fuel prices are updated.
## Employee Duty and Nozzle Allocation

- Each employee is assigned a configurable number of nozzles.
- Nozzle allocation must be dynamic and must not assume equal allocation.
- Example: With 12 nozzles and 6 employees, each employee may be assigned 2 nozzles.
- Each employee is responsible for the readings and sales of their assigned nozzles.
- Employees record opening meter readings before starting duty and closing readings when leaving duty.
- Each employee's duty is normally 24 hours, with configurable duty start and end times.
- The system must preserve historical employee and nozzle assignments.
- Prevent overlapping assignments of the same nozzle to different employees.

## Station Business-Day Configuration

- Each petrol bunk can configure its own 24-hour business-day start time.
- Examples: 9 AM to 9 AM, 10 AM to 10 AM, or 8 PM to 8 PM.
- Do not assume that every station starts its business day at midnight.
- Employee duty periods and station business-day periods must be tracked separately.
- Reports must correctly group transactions according to the station's configured business day.

## Employee Reading and Sales Records

- Record opening and closing readings separately for every assigned nozzle.
- Calculate gross litres as closing reading minus opening reading.
- Deduct ordinary testing consumption and density-test quantities dispensed through the nozzle when calculating sale litres.
- Maintain density-test returns separately for tank stock reconciliation.
- Calculate nozzle sales value using the applicable historical fuel price.
- Generate employee-wise and station-wise sales reports.

## Accountant Dashboard and Cash Reconciliation

- Provide a dedicated accountant dashboard.
- Allow the accountant to review employee opening readings, closing readings and nozzle sales.
- Record actual cash handed over by each employee.
- Record PhonePe/UPI collections, card payments, fleet card transactions and individual customer credit.
- Calculate expected cash automatically.

Expected Cash = Total Nozzle Sales Value - UPI/PhonePe - Card Payments - Fleet Card Sales - Individual Customer Credit.

Duty Less = Expected Cash - Actual Cash Handed Over.

- Display expected cash, actual cash, duty less or excess cash separately.
- Maintain employee-wise daily reconciliation records.
- Allow authorised corrections with reason and audit history.

## Duty Less and Employee Salary Management

- Maintain an individual Duty Less ledger for every employee.
- Record cash shortfalls against the responsible employee.
- Allow duty less to be marked as pending, recovered, waived or adjusted with authorised approval.
- Support recovery through salary deductions.
- Allow an authorised accountant to record an expense against an employee when instructed.
- Link every adjustment to its employee, date, amount and reason.
- Prevent duplicate recovery when an amount is already accounted for as an expense.
- Show pending duty less, recovered amounts and remaining salary deductions.
- Maintain monthly employee salary and deduction history.

## Employee and Accountant Reports

- Daily employee-wise nozzle sales.
- Employee-wise cash handover reports.
- Expected cash versus actual cash comparison.
- Daily and monthly duty less reports.
- Employee salary deduction statements.
- Outstanding duty less balances.
- Accountant correction and audit history.
- Export reports for accounting and management.
