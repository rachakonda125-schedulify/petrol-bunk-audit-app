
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
