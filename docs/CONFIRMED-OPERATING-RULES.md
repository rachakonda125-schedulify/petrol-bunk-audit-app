
## Confirmed Operating Rules – Butchibabu Filling Station Pilot

### Business identity
- Pilot business: Butchibabu Filling Station
- Location: Ethakota, Andhra Pradesh, India.
- Fuel types: MS (Petrol) and HSD (Diesel).
- This is the first pilot station, not a hardcoded restriction. Other fuel stations must be able to register independently.

### Dynamic station configuration
- Do not hardcode the number of nozzles, machines, or their arrangement.
- During station setup, the administrator enters the nozzle count.
- Provide an Add Nozzle (+) option to add nozzles later.
- Each nozzle has a configurable unique ID and fuel type.
- Support different station layouts and equipment configurations.

### Duty and handover
- Station operations continue for 24 hours.
- Employees work until their assigned duty ends; do not assume fixed 8-hour or 12-hour shifts.
- There is no overlap between outgoing and incoming employees.
- At handover, the outgoing employee's closing meter reading automatically becomes the incoming employee's opening meter reading for that nozzle.
- Record employee identity, duty start and end times, and handover details.
- Preserve an audit history of corrections, including the old value, new value, authorized person, and reason.

### Nozzle sales calculation
- Gross litres = Closing meter reading - Opening meter reading.
- Net sale litres = Gross litres - Testing litres.
- Testing litres must be recorded separately for each applicable nozzle and duty period.
- Calculate sales value using net sale litres and the applicable fuel selling price.
- Validate readings and flag negative or unusual differences for review.

### Daily reporting
- The paper daily sales sheet represents the whole business day.
- Combine all employee duty periods into one daily report.
- Maintain nozzle-wise, fuel-wise, employee-wise and payment-wise records.
- Support cash denomination entry and automatic denomination totals.
## Employee-Wise 24-Hour Duty and Nozzle Allocation

- Each employee is responsible for their assigned nozzles during their 24-hour duty.
- The number of nozzles assigned to each employee is configurable.
- Employee count and nozzle count must be dynamic.
- Nozzle allocation may be unequal between employees.
- A nozzle must not be assigned to two employees for overlapping duty periods.
- Each employee records the opening meter reading before starting duty and closing meter reading when completing duty.
- Each employee is responsible only for their assigned nozzles.
- Preserve historical readings and allocation records if assignments change.
- Calculate employee-wise sales separately and combine them for station-level reporting.

## Business-Day Configuration

- Each station has a configurable 24-hour business-day start time.
- Examples: 9 AM to 9 AM, 10 AM to 10 AM, or 8 PM to 8 PM.
- Do not hardcode a universal business-day start time.
- Employee duty records and station business-day records are separate.
- Employee readings and sales must be correctly included in the relevant station business-day report.

## Accountant Workflow and Cash Reconciliation

- Employees submit their opening readings, closing readings and actual cash handover to the accountant.
- The accountant records and verifies the readings and prepares the daily audit.
- The accountant records UPI/PhonePe, card swiping, fleet card transactions, individual customer credit and other applicable payment deductions.
- Expected cash = Total nozzle sales value - UPI/PhonePe - Card payments - Fleet card sales - Individual customer credit.
- Duty Less = Expected cash - Actual cash handed over.
- Calculate and maintain employee-wise reconciliation records.
- The accountant can review and correct entries only with appropriate authorisation and an audit trail.

## Employee Duty Less and Salary Recovery

- Record any shortfall between expected cash and actual cash handed over as Duty Less.
- Maintain a separate employee-wise Duty Less ledger.
- Duty Less may be marked as pending salary recovery, recovered, waived or adjusted with authorised approval.
- If an amount is recorded as an expense against an employee, retain the employee reference and reason.
- Prevent the same amount from being counted both as an expense and as a salary deduction.
- Maintain salary deduction history and outstanding balances.
- Every adjustment must record its date, amount, reason and authorising person.
