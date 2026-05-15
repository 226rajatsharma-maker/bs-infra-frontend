# Software Requirements Specification (SRS)
# BS Infra — Complete Management System v5

**Document Version:** 1.0  
**Date:** May 12, 2026  
**Prepared By:** BS Infra Development Team  
**Language:** English / Hindi (Bilingual System)

---

## TABLE OF CONTENTS

1. Introduction
2. Overall Description
3. User Roles & Permissions
4. Functional Requirements (Module-wise)
5. Database Schema
6. UML Diagrams
7. API Endpoints
8. Non-Functional Requirements
9. Use Cases
10. Test Cases

---

## 1. INTRODUCTION

### 1.1 Purpose
This SRS defines the complete requirements for BS Infra Management System — a full-stack web application for managing infrastructure construction operations including people, materials, orders, invoices, salary, expenses, projects, vehicles, payments, subcontractors, and site activities.

### 1.2 Scope
BS Infra Management System covers:
- Multi-role user authentication (Boss, Site Incharge, Site Engineer, Supervisor, Worker, Driver, Storekeeper, Supplier, Client)
- 18 functional modules: People, Orders/PO, Store, Site Dispatch, Invoice, Salary, Expense, Projects, Vehicle, Payments, Subcontractor, WhatsApp Hub, Supervisor Entry, Running Bill, Labour Register, Material Reconciliation, Safety Checklist, Boss Dashboard
- WhatsApp & Email communication integration
- Real-time inventory tracking
- Financial management (invoicing, salary, expenses, payments)
- Multi-department support: LT/HT Line, Water Pipeline, Sewer Line, Gas Pipeline, Crusher

### 1.3 Definitions & Acronyms
| Term | Meaning |
|------|---------|
| PO | Purchase Order |
| GST | Goods and Services Tax |
| TDS | Tax Deducted at Source |
| WO | Work Order |
| RB | Running Bill |
| OT | Overtime |
| PPE | Personal Protective Equipment |
| INR | Indian Rupee (Rs.) |
| ACSR | Aluminium Conductor Steel Reinforced |
| LT | Low Tension |
| HT | High Tension |
| MT | Metric Ton |
| RMT | Running Meter |

### 1.4 Technology Stack
| Layer | Technology |
|-------|-----------|
| Frontend | HTML5, CSS3, Vanilla JavaScript |
| Backend | Node.js + Express.js |
| Database | PostgreSQL (primary) + Redis (cache/sessions) |
| Authentication | JWT (JSON Web Tokens) + bcrypt |
| File Storage | Local filesystem / AWS S3 |
| WhatsApp | WhatsApp Business API / wa.me links |
| Email | Nodemailer + SMTP |
| PDF Generation | Puppeteer / PDFKit |
| Hosting | VPS / AWS EC2 |

---

## 2. OVERALL DESCRIPTION

### 2.1 Product Perspective
BS Infra is a standalone web-based ERP system tailored for Indian infrastructure construction companies. It replaces manual registers, Excel sheets, and disconnected tools with a unified platform accessible from any device.

### 2.2 Product Functions (Summary)
- **People Management:** Directory of all staff, suppliers, clients with contact info
- **Purchase Orders:** Create PO, send via WhatsApp/Email, track delivery status
- **Store/Inventory:** Opening stock, material IN/OUT, balance tracking, low-stock alerts
- **Site Dispatch:** Send material from store to site, driver assignment, WhatsApp notification
- **Invoice:** GST invoice generation, multi-line items, WhatsApp/Email delivery
- **Salary:** Worker salary calculation with attendance, OT, advance, deductions, slip generation
- **Expense:** Category-wise expense tracking with department allocation
- **Projects:** Timeline, progress tracking, deadline management
- **Vehicle/Equipment:** Fuel logs, maintenance, trip logs, repair tracking
- **Client Payments:** Invoice-wise payment tracking, outstanding management, reminders
- **Subcontractor:** Registration, work orders, payment with retention/TDS
- **WhatsApp Hub:** Daily reports, shortage alerts, payment reminders, custom messages
- **Supervisor Entry:** Daily attendance, progress, problems, tomorrow's plan
- **Running Bill:** Monthly progressive billing to clients
- **Labour Register:** Muster roll, monthly attendance, wage slips
- **Material Reconciliation:** Ordered vs Received vs Used vs Balance report
- **Safety Checklist:** Daily PPE and site condition verification
- **Boss Dashboard:** Company-wide overview, alerts, outstanding payments

### 2.3 User Classes
| Role | Access Level | Primary Use |
|------|-------------|-------------|
| Boss/Owner | Full Access | Dashboard, all reports, approvals |
| Site Incharge | High | Projects, dispatch, supervisor reports |
| Site Engineer | High | Technical entries, material, checklist |
| Supervisor | Medium | Daily entry, attendance, progress |
| Worker | Low | View own salary slip only |
| Driver | Low | View dispatch assignments |
| Storekeeper | Medium | Store IN/OUT, inventory management |
| Supplier | External | View PO sent to them |
| Client | External | View invoices, running bills, payments |
| Admin | Super | User management, subscription, all data |

### 2.4 Operating Environment
- Modern web browsers (Chrome 90+, Firefox 88+, Safari 14+, Edge 90+)
- Mobile responsive (min 320px width)
- Internet connection required for WhatsApp/Email features
- Offline mode: read-only with local cache (future scope)

---

## 3. USER ROLES & PERMISSIONS

### 3.1 Role-Permission Matrix

| Module | Boss | Site Incharge | Site Engineer | Supervisor | Worker | Driver | Storekeeper | Supplier | Client | Admin |
|--------|------|--------------|--------------|------------|--------|--------|-------------|----------|--------|-------|
| People - View | ✅ | ✅ | ✅ | ✅ | ❌ | ❌ | ✅ | ❌ | ❌ | ✅ |
| People - Add/Edit | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ |
| People - Delete | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ |
| Orders - View | ✅ | ✅ | ✅ | ✅ | ❌ | ❌ | ✅ | ✅ | ❌ | ✅ |
| Orders - Create | ✅ | ✅ | ✅ | ❌ | ❌ | ❌ | ✅ | ❌ | ❌ | ✅ |
| Orders - Receive | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ✅ | ❌ | ❌ | ✅ |
| Store - View | ✅ | ✅ | ✅ | ✅ | ❌ | ❌ | ✅ | ❌ | ❌ | ✅ |
| Store - Add Stock | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ✅ | ❌ | ❌ | ✅ |
| Site Dispatch | ✅ | ✅ | ✅ | ❌ | ❌ | ✅ | ✅ | ❌ | ❌ | ✅ |
| Invoice - Create | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ |
| Invoice - View | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ | ✅ |
| Salary - View All | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ |
| Salary - Own Slip | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ❌ | ❌ | ✅ |
| Salary - Create | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ |
| Expense - View | ✅ | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ |
| Expense - Add | ✅ | ✅ | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ |
| Projects - View | ✅ | ✅ | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ✅ | ✅ |
| Projects - Manage | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ |
| Vehicle - View | ✅ | ✅ | ✅ | ❌ | ❌ | ✅ | ❌ | ❌ | ❌ | ✅ |
| Vehicle - Log | ✅ | ✅ | ✅ | ❌ | ❌ | ✅ | ❌ | ❌ | ❌ | ✅ |
| Payments - View | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ | ✅ |
| Payments - Record | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ |
| Subcontractor | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ |
| WhatsApp Hub | ✅ | ✅ | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ |
| Supervisor Entry | ✅ | ✅ | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ |
| Running Bill | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ | ✅ |
| Labour Register | ✅ | ✅ | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ |
| Material Recon | ✅ | ✅ | ✅ | ❌ | ❌ | ❌ | ✅ | ❌ | ❌ | ✅ |
| Safety Checklist | ✅ | ✅ | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ |
| Boss Dashboard | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ |
| Admin Panel | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ |

### 3.2 Role Descriptions

**Boss/Owner**
- Full read/write access to all modules
- Can view Boss Dashboard with company-wide KPIs
- Can approve/reject large expenses and work orders
- Receives WhatsApp daily summary

**Site Incharge**
- Manages day-to-day site operations
- Can create orders, dispatch material, manage projects
- Cannot access Boss Dashboard or Admin Panel
- Submits supervisor reports

**Site Engineer**
- Technical entries: material, checklist, dispatch
- Can add expenses, vehicle logs
- Cannot manage people, salary, or payments

**Supervisor**
- Daily attendance entry, progress reports
- Can submit supervisor daily report
- Can add expenses (petty cash)
- View-only for most modules

**Worker**
- Can only view their own salary slip
- No access to financial or management data

**Driver**
- Can view dispatch assignments
- Can add vehicle fuel/trip logs for assigned vehicles

**Storekeeper**
- Full access to Store module
- Can receive orders (mark as Received)
- Can add opening stock and dispatch material
- Cannot access financial modules

**Supplier**
- External login: can view POs sent to them
- Can update delivery status on their orders

**Client**
- External login: can view their invoices, running bills, payment status
- Cannot see internal operations

**Admin (Super)**
- Full system access
- User management: create/edit/delete users
- Subscription management
- Data backup and restore
- Can impersonate any user for support

---

## 4. FUNCTIONAL REQUIREMENTS

### 4.1 Module: People Management

**FR-PPL-01:** System shall allow adding a person with: Full Name, Mobile (91XXXXXXXXXX format), Email (optional), Role, Department, Daily Wage, Join Date.

**FR-PPL-02:** System shall validate mobile number format (10 digits after country code 91).

**FR-PPL-03:** System shall display people directory filterable by role: Boss, Site Incharge, Site Engineer, Supervisor, Worker, Driver, Supplier, Client.

**FR-PPL-04:** Each person card shall show: initials avatar, name, role badge, department, mobile, daily wage.

**FR-PPL-05:** System shall provide direct WhatsApp link (wa.me) and Email link for each person.

**FR-PPL-06:** System shall allow deleting a person with confirmation prompt.

**FR-PPL-07:** People data shall auto-populate dropdowns in: Orders (Supplier), Invoice (Client), Salary (Worker), Expense (Paid By), Projects (Client, Site Incharge), Vehicle (Driver), Payments (Client), WhatsApp Hub (Recipients), Subcontractor (Driver).

**FR-PPL-08:** Roles available: boss, site_incharge, site_engineer, supervisor, worker, driver, storekeeper, supplier, client.

**FR-PPL-09:** Departments available: LT/HT Line, Water Pipeline, Sewer Line, Gas Pipeline, Crusher, Store, Management.

---

### 4.2 Module: Orders / Purchase Order

**FR-ORD-01:** System shall allow creating a Purchase Order with: Supplier (from People), Order Date, Material (from master list or custom), Quantity, Unit, Rate, Expected Delivery Date, Department, Special Instructions.

**FR-ORD-02:** Material master list shall contain 90+ predefined materials covering LT/HT, Water, Sewer, Gas, Crusher, Safety categories.

**FR-ORD-03:** System shall auto-generate PO number in format ORD-{sequential}.

**FR-ORD-04:** System shall generate PO text preview with all details.

**FR-ORD-05:** System shall provide WhatsApp link to send PO to supplier's mobile.

**FR-ORD-06:** System shall provide Email link to send PO to supplier's email.

**FR-ORD-07:** Orders list shall show: ID, Material, Supplier, Qty, Dept, Delivery Date, Status, Action.

**FR-ORD-08:** Order status shall be: Pending → Received.

**FR-ORD-09:** On marking order as Received, system shall automatically add quantity to Store inventory.

**FR-ORD-10:** Orders shall be filterable by: All, Pending, Received.

**FR-ORD-11:** Units available: Nos, Meter, Kg, MT, Liter, Bag, Set, Pair.

---

### 4.3 Module: Store / Inventory

**FR-STR-01:** System shall allow adding Opening Stock with: Material, Quantity, Unit, Department, Note.

**FR-STR-02:** Store shall track: Total IN (opening + received), Dispatched (OUT), Balance (IN - OUT).

**FR-STR-03:** Store dashboard shall show 4 metrics: Total Items, OK Stock, Low Stock, Out of Stock.

**FR-STR-04:** Low stock threshold: balance < 25% of total IN.

**FR-STR-05:** Out of stock: balance = 0.

**FR-STR-06:** System shall show alert banners for low-stock items.

**FR-STR-07:** Store table shall show: Material, Dept, Source (Opening/Order), Total In, Dispatched, Balance, Status, History button.

**FR-STR-08:** Material Movement log shall record every IN and OUT transaction with: Date, Material, Type, Qty, By/From, Location, Running Balance.

**FR-STR-09:** Movement log shall be filterable by: All, IN, OUT, and by specific material.

**FR-STR-10:** Clicking History on a material shall filter movement log to that material.

---

### 4.4 Module: Site Dispatch

**FR-DSP-01:** System shall allow dispatching material from store to site with: Material (from store with available qty), Site Location, Quantity, Driver/Person, Date.

**FR-DSP-02:** System shall show available quantity in store before dispatch.

**FR-DSP-03:** System shall prevent dispatch if quantity exceeds available stock.

**FR-DSP-04:** On dispatch, store balance shall be reduced and movement log updated.

**FR-DSP-05:** System shall generate WhatsApp message for driver with dispatch details.

**FR-DSP-06:** Dispatch history table shall show: Material, Location, Qty, Dept, Driver, Date.

---

### 4.5 Module: Invoice

**FR-INV-01:** System shall allow creating GST invoice with: Client, Invoice Date, Project, Work Period, Line Items (Description, Qty, Rate), GST %.

**FR-INV-02:** GST options: 0%, 5%, 12%, 18%.

**FR-INV-03:** System shall auto-calculate: Subtotal, GST Amount, Total.

**FR-INV-04:** System shall generate formatted invoice preview with: Invoice No (INV-XXXXX), BS Infra branding, Bill To, Project details, itemized table, totals.

**FR-INV-05:** Invoice No shall be auto-generated as INV-{5-digit timestamp suffix}.

**FR-INV-06:** System shall allow adding multiple line items dynamically.

**FR-INV-07:** System shall generate WhatsApp message with invoice summary for client.

**FR-INV-08:** System shall generate Email with invoice details for client.

**FR-INV-09:** Invoice shall include payment terms: "Payment due within 30 days."

---

### 4.6 Module: Salary / Vetan

**FR-SAL-01:** System shall calculate salary with: Worker, Month, Days Present, Daily Wage, Overtime Days (1.5x rate), Advance, Deductions.

**FR-SAL-02:** Formula: Net = (Days × Wage) + (OT Days × Wage × 1.5) - Advance - Deductions.

**FR-SAL-03:** System shall auto-fill daily wage from worker's People record.

**FR-SAL-04:** System shall save salary records with all calculation details.

**FR-SAL-05:** Salary summary shall show: Total Paid, Total Advances, Record Count, Unique Workers.

**FR-SAL-06:** System shall generate salary slip and send via WhatsApp to worker's mobile.

**FR-SAL-07:** Salary records table: Worker, Month, Days, Wage/Day, Advance, Net Pay, Slip button.

---

### 4.7 Module: Expense / Kharch

**FR-EXP-01:** System shall record expenses with: Date, Category, Amount, Department, Description, Paid By.

**FR-EXP-02:** Expense categories: Petrol/Diesel, Labour Payment, Material Purchase, Vehicle Repair, Equipment Repair, Office Expense, Toll/Transport, Food/Tea, Site Expense, Electricity, Other.

**FR-EXP-03:** Expense summary shall show: Total, Today's Total, This Month's Total, Entry Count.

**FR-EXP-04:** Expenses shall be filterable by category.

**FR-EXP-05:** Expense table: Date, Category, Description, Dept, Paid By, Amount.

---

### 4.8 Module: Projects

**FR-PRJ-01:** System shall allow creating projects with: Name, Client, Department, Site Incharge, Start Date, Deadline, Contract Value, Progress %, Scope of Work.

**FR-PRJ-02:** Project status shall be auto-calculated: Active (in progress, not past deadline), Delayed (past deadline, not 100%), Completed (100% progress).

**FR-PRJ-03:** Projects shall be filterable by: All, Active, Completed, Delayed.

**FR-PRJ-04:** Project card shall show: name, client, department, incharge, dates, contract value, progress bar, status badge.

---

### 4.9 Module: Vehicle / Equipment

**FR-VEH-01:** System shall allow registering vehicles/equipment with: Name, Number, Type, Department.

**FR-VEH-02:** Vehicle types: JCB/Excavator, Truck, Tempo, Car/Jeep, Motorcycle, Crane, Compressor, Generator, Other.

**FR-VEH-03:** System shall allow adding vehicle logs with: Vehicle, Date, Log Type, Amount, Fuel (Liter)/KM, Driver, Description.

**FR-VEH-04:** Log types: Fuel Fill, Maintenance, Repair, Trip Log, Breakdown.

**FR-VEH-05:** Vehicle summary: Total Expense, Total Fuel (Liters), Entry Count, Vehicle Count.

**FR-VEH-06:** Vehicle log table: Date, Vehicle, Type, Description, Fuel/KM, Driver, Amount.

---

### 4.10 Module: Client Payments

**FR-PAY-01:** System shall track client payments with: Client, Invoice/Reference, Invoice Amount, Amount Received, Payment Date, Payment Mode.

**FR-PAY-02:** Outstanding = Invoice Amount - Amount Received (auto-calculated).

**FR-PAY-03:** Payment modes: Cash, NEFT/RTGS, UPI, Cheque.

**FR-PAY-04:** Payment summary: Total Invoiced, Total Received, Total Outstanding, Record Count.

**FR-PAY-05:** System shall generate WhatsApp payment reminder message for client.

**FR-PAY-06:** Payment table: Client, Invoice, Total, Received, Outstanding, Mode, Date, Delete.

---

### 4.11 Module: Subcontractor

**FR-SUB-01:** System shall allow registering subcontractors with: Firm/Person Name, Mobile, Email, GST Number, Work Type, Department, Address.

**FR-SUB-02:** Work types: Labour Contractor, Civil Contractor, Electrical Contractor, Pipe Laying Contractor, Crusher Contractor, Excavation Contractor, Transport Contractor, Other.

**FR-SUB-03:** System shall allow creating Work Orders with: Subcontractor, Date, Project/Location, Department, Scope of Work, Contract Amount, Start Date, Completion Date, Advance %.

**FR-SUB-04:** Advance Amount = Contract Amount × Advance % / 100 (auto-calculated).

**FR-SUB-05:** System shall send Work Order via WhatsApp to subcontractor.

**FR-SUB-06:** System shall track subcontractor payments with: Running Bill, Retention %, TDS %, Advance Deduction, Other Deductions, Net Payable.

**FR-SUB-07:** Net Payable = Running Bill - (Bill × Retention%) - (Bill × TDS%) - Advance Deduction - Other Deductions.

**FR-SUB-08:** System shall generate payment slip and send via WhatsApp.

**FR-SUB-09:** Subcontractor list tabs: Registered, Work Orders, Payments.

---

### 4.12 Module: WhatsApp Hub

**FR-WA-01:** System shall support 4 message types: Daily Report, Shortage Alert, Payment Reminder, Custom.

**FR-WA-02 Daily Report fields:** Department, Location, Team Name, Workers Present, Key Update.

**FR-WA-03 Shortage Alert fields:** Material, Required Qty, Available Qty, Urgency level.

**FR-WA-04 Payment Reminder fields:** Client, Invoice No, Amount Due, Due Date.

**FR-WA-05 Custom fields:** Message Type, Free-text Message.

**FR-WA-06:** System shall show all people as checkboxes for recipient selection.

**FR-WA-07:** System shall generate preview of message before sending.

**FR-WA-08:** System shall generate individual WhatsApp links for each selected recipient.

---

### 4.13 Module: Supervisor Entry

**FR-SUP-01:** System shall allow supervisor daily report with: Supervisor Name, Report Date.

**FR-SUP-02 Attendance section:** Present, Absent, Half Day counts with live metrics.

**FR-SUP-03 Today's Work:** Progress %, Date, Location.

**FR-SUP-04 Total Progress:** Work Completed (quantity), Unit, Total Target.

**FR-SUP-05 Problems:** Location, Problem Type, Problem Details.

**FR-SUP-06 Tomorrow's Plan:** Location, Target Quantity, Plan Details.

**FR-SUP-07:** System shall save report and allow sending to Boss via WhatsApp.

**FR-SUP-08:** Problem types: Material Shortage, Labour Issue, Equipment Breakdown, Site Access Problem, Weather Issue, Utility Conflict, Permission Issue, Other.

---

### 4.14 Module: Running Bill

**FR-RB-01:** System shall generate running bills with: Client, Bill Date, Project/Work, Bill Period, Contract Amount, Work Done %, Previous Billed Amount, Retention %, Remarks.

**FR-RB-02:** Bill Amount = Contract Amount × Work Done % / 100.

**FR-RB-03:** Net Payable = Bill Amount - Previous Billed - (Bill Amount × Retention%).

**FR-RB-04:** System shall generate formatted running bill document preview.

**FR-RB-05:** System shall allow sending running bill via WhatsApp.

**FR-RB-06:** System shall allow printing/PDF of running bill.

**FR-RB-07:** Running bill history shall list all bills with summary.

---

### 4.15 Module: Labour Register

**FR-LBR-01:** System shall maintain labour register with: Worker Name, Father's Name, Mobile, Trade, Daily Wage, Joining Date, Department, Address.

**FR-LBR-02:** Trades: Helper, Mason, Electrician, Plumber, Carpenter, Welder, Driver, Operator, Supervisor.

**FR-LBR-03:** System shall record monthly attendance: Worker, Month, Days Present, OT Days, Advance.

**FR-LBR-04:** Net Wage = (Days × Wage) + (OT × Wage × 1.5) - Advance.

**FR-LBR-05:** System shall generate Muster Roll filterable by Month and Department.

**FR-LBR-06:** System shall allow printing Muster Roll in government format.

**FR-LBR-07:** System shall generate wage slip and send via WhatsApp.

---

### 4.16 Module: Material Reconciliation

**FR-MRC-01:** System shall generate reconciliation report showing: Material, Dept, Ordered Qty, Received Qty, Dispatched Qty, Balance, Pending Order Qty, Status.

**FR-MRC-02:** Data shall be derived from: Orders (ordered), Store (received), Dispatches (used).

**FR-MRC-03:** Report shall be filterable by Department and Status (OK/Low/Out).

**FR-MRC-04:** Summary metrics: Total Ordered, Received, Dispatched, Balance.

**FR-MRC-05:** System shall allow printing reconciliation report.

---

### 4.17 Module: Safety Checklist

**FR-CKL-01:** System shall support daily safety checklist with: Site/Location, Date, Supervisor Name.

**FR-CKL-02 PPE Items:** Safety Helmet, Safety Belt/Harness, Safety Shoes, Hand Gloves, Eye Protection, Reflective Jacket, First Aid Kit Available.

**FR-CKL-03 Site Conditions:** Barricading Done, Warning Signs Placed, Excavation Shored, Electrical Isolation Done, Fire Extinguisher Available, Emergency Contact Posted.

**FR-CKL-04:** Each item shall have: checkbox (Yes/No/NA) and remarks field.

**FR-CKL-05:** System shall save checklist with timestamp.

**FR-CKL-06:** System shall send checklist summary to Boss via WhatsApp.

**FR-CKL-07:** Previous checklists shall be listed with date, site, supervisor, compliance score.

---

### 4.18 Module: Boss Dashboard

**FR-BSS-01:** Dashboard shall show today's overview: Workers Present, Active Orders, Today's Expense, Total Outstanding.

**FR-BSS-02:** Department-wise progress bars for all 5 departments.

**FR-BSS-03:** Alerts section: low stock items, delayed projects, overdue payments.

**FR-BSS-04:** Outstanding payments table: Client, Invoice, Total, Received, Due.

**FR-BSS-05:** Expense breakdown by category with progress bars.

**FR-BSS-06:** System shall allow sending daily summary to all people via WhatsApp.

---

## 5. DATABASE SCHEMA

### 5.1 Table: users
```sql
CREATE TABLE users (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  username    VARCHAR(50) UNIQUE NOT NULL,
  password    VARCHAR(255) NOT NULL,          -- bcrypt hash
  role        VARCHAR(30) NOT NULL,            -- boss, site_incharge, etc.
  company_id  UUID REFERENCES companies(id),
  is_active   BOOLEAN DEFAULT true,
  created_at  TIMESTAMP DEFAULT NOW(),
  updated_at  TIMESTAMP DEFAULT NOW()
);
```

### 5.2 Table: companies
```sql
CREATE TABLE companies (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name          VARCHAR(100) NOT NULL,
  subscription_expiry DATE,
  is_active     BOOLEAN DEFAULT true,
  created_at    TIMESTAMP DEFAULT NOW()
);
```

### 5.3 Table: people
```sql
CREATE TABLE people (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id  UUID REFERENCES companies(id) NOT NULL,
  name        VARCHAR(100) NOT NULL,
  mobile      VARCHAR(15) NOT NULL,
  email       VARCHAR(100),
  role        VARCHAR(30) NOT NULL,
  department  VARCHAR(50),
  daily_wage  NUMERIC(10,2) DEFAULT 0,
  join_date   DATE,
  is_active   BOOLEAN DEFAULT true,
  created_at  TIMESTAMP DEFAULT NOW(),
  updated_at  TIMESTAMP DEFAULT NOW()
);
CREATE INDEX idx_people_company ON people(company_id);
CREATE INDEX idx_people_role ON people(role);
```

### 5.4 Table: materials (master list)
```sql
CREATE TABLE materials (
  id        SERIAL PRIMARY KEY,
  name      VARCHAR(150) UNIQUE NOT NULL,
  category  VARCHAR(50),          -- LT/HT, Water, Sewer, Gas, Crusher, Safety, General
  default_unit VARCHAR(20)
);
```

### 5.5 Table: orders
```sql
CREATE TABLE orders (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id    UUID REFERENCES companies(id) NOT NULL,
  order_no      VARCHAR(20) NOT NULL,
  supplier_id   UUID REFERENCES people(id),
  material_name VARCHAR(150) NOT NULL,
  quantity      NUMERIC(12,3) NOT NULL,
  unit          VARCHAR(20),
  rate          NUMERIC(12,2) DEFAULT 0,
  department    VARCHAR(50),
  order_date    DATE,
  delivery_date DATE,
  notes         TEXT,
  status        VARCHAR(20) DEFAULT 'Pending',  -- Pending, Received
  received_date DATE,
  created_by    UUID REFERENCES users(id),
  created_at    TIMESTAMP DEFAULT NOW(),
  updated_at    TIMESTAMP DEFAULT NOW()
);
CREATE INDEX idx_orders_company ON orders(company_id);
CREATE INDEX idx_orders_status ON orders(status);
```

### 5.6 Table: store_inventory
```sql
CREATE TABLE store_inventory (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id    UUID REFERENCES companies(id) NOT NULL,
  material_name VARCHAR(150) NOT NULL,
  department    VARCHAR(50),
  unit          VARCHAR(20),
  total_in      NUMERIC(12,3) DEFAULT 0,
  dispatched    NUMERIC(12,3) DEFAULT 0,
  source        VARCHAR(50),   -- Opening Stock, Order Received
  updated_at    TIMESTAMP DEFAULT NOW(),
  UNIQUE(company_id, material_name, department)
);
```

### 5.7 Table: material_movements
```sql
CREATE TABLE material_movements (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id    UUID REFERENCES companies(id) NOT NULL,
  move_date     DATE NOT NULL,
  material_name VARCHAR(150) NOT NULL,
  department    VARCHAR(50),
  move_type     VARCHAR(10) NOT NULL,   -- in, out
  quantity      NUMERIC(12,3) NOT NULL,
  unit          VARCHAR(20),
  by_person     VARCHAR(100),
  location      VARCHAR(200),
  balance       NUMERIC(12,3),
  reference_id  UUID,                   -- order_id or dispatch_id
  created_at    TIMESTAMP DEFAULT NOW()
);
CREATE INDEX idx_movements_company ON material_movements(company_id);
CREATE INDEX idx_movements_material ON material_movements(material_name);
```

### 5.8 Table: dispatches
```sql
CREATE TABLE dispatches (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id    UUID REFERENCES companies(id) NOT NULL,
  material_name VARCHAR(150) NOT NULL,
  department    VARCHAR(50),
  location      VARCHAR(200) NOT NULL,
  quantity      NUMERIC(12,3) NOT NULL,
  unit          VARCHAR(20),
  dispatch_date DATE NOT NULL,
  driver_id     UUID REFERENCES people(id),
  created_by    UUID REFERENCES users(id),
  created_at    TIMESTAMP DEFAULT NOW()
);
CREATE INDEX idx_dispatches_company ON dispatches(company_id);
```

### 5.9 Table: invoices
```sql
CREATE TABLE invoices (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id    UUID REFERENCES companies(id) NOT NULL,
  invoice_no    VARCHAR(20) NOT NULL,
  client_id     UUID REFERENCES people(id),
  invoice_date  DATE NOT NULL,
  project_name  VARCHAR(200),
  work_period   VARCHAR(100),
  subtotal      NUMERIC(12,2) NOT NULL,
  gst_percent   NUMERIC(5,2) DEFAULT 0,
  gst_amount    NUMERIC(12,2) DEFAULT 0,
  total_amount  NUMERIC(12,2) NOT NULL,
  created_by    UUID REFERENCES users(id),
  created_at    TIMESTAMP DEFAULT NOW()
);
CREATE INDEX idx_invoices_company ON invoices(company_id);
```

### 5.10 Table: invoice_items
```sql
CREATE TABLE invoice_items (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  invoice_id  UUID REFERENCES invoices(id) ON DELETE CASCADE,
  description VARCHAR(300) NOT NULL,
  quantity    NUMERIC(10,2) NOT NULL,
  rate        NUMERIC(12,2) NOT NULL,
  amount      NUMERIC(12,2) NOT NULL
);
```

### 5.11 Table: salary_records
```sql
CREATE TABLE salary_records (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id    UUID REFERENCES companies(id) NOT NULL,
  record_no     VARCHAR(20) NOT NULL,
  worker_id     UUID REFERENCES people(id) NOT NULL,
  month         VARCHAR(7) NOT NULL,        -- YYYY-MM
  days_present  INTEGER NOT NULL,
  daily_wage    NUMERIC(10,2) NOT NULL,
  ot_days       INTEGER DEFAULT 0,
  advance       NUMERIC(10,2) DEFAULT 0,
  deductions    NUMERIC(10,2) DEFAULT 0,
  net_payable   NUMERIC(10,2) NOT NULL,
  note          TEXT,
  created_by    UUID REFERENCES users(id),
  created_at    TIMESTAMP DEFAULT NOW()
);
CREATE INDEX idx_salary_company ON salary_records(company_id);
CREATE INDEX idx_salary_worker ON salary_records(worker_id);
```

### 5.12 Table: expenses
```sql
CREATE TABLE expenses (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id  UUID REFERENCES companies(id) NOT NULL,
  exp_date    DATE NOT NULL,
  category    VARCHAR(50) NOT NULL,
  amount      NUMERIC(12,2) NOT NULL,
  department  VARCHAR(50),
  description TEXT,
  paid_by_id  UUID REFERENCES people(id),
  created_by  UUID REFERENCES users(id),
  created_at  TIMESTAMP DEFAULT NOW()
);
CREATE INDEX idx_expenses_company ON expenses(company_id);
CREATE INDEX idx_expenses_date ON expenses(exp_date);
```

### 5.13 Table: projects
```sql
CREATE TABLE projects (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id      UUID REFERENCES companies(id) NOT NULL,
  name            VARCHAR(200) NOT NULL,
  client_id       UUID REFERENCES people(id),
  department      VARCHAR(50),
  incharge_id     UUID REFERENCES people(id),
  start_date      DATE,
  deadline        DATE,
  contract_value  NUMERIC(15,2) DEFAULT 0,
  progress_pct    INTEGER DEFAULT 0,
  scope_of_work   TEXT,
  status          VARCHAR(20),    -- Active, Completed, Delayed
  created_by      UUID REFERENCES users(id),
  created_at      TIMESTAMP DEFAULT NOW(),
  updated_at      TIMESTAMP DEFAULT NOW()
);
CREATE INDEX idx_projects_company ON projects(company_id);
CREATE INDEX idx_projects_status ON projects(status);
```

### 5.14 Table: vehicles
```sql
CREATE TABLE vehicles (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id  UUID REFERENCES companies(id) NOT NULL,
  name        VARCHAR(100) NOT NULL,
  vehicle_no  VARCHAR(50),
  type        VARCHAR(50),
  department  VARCHAR(50),
  is_active   BOOLEAN DEFAULT true,
  created_at  TIMESTAMP DEFAULT NOW()
);
```

### 5.15 Table: vehicle_logs
```sql
CREATE TABLE vehicle_logs (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id  UUID REFERENCES companies(id) NOT NULL,
  vehicle_id  UUID REFERENCES vehicles(id) NOT NULL,
  log_date    DATE NOT NULL,
  log_type    VARCHAR(50) NOT NULL,
  amount      NUMERIC(10,2) DEFAULT 0,
  fuel_liters NUMERIC(10,2),
  km          NUMERIC(10,2),
  driver_id   UUID REFERENCES people(id),
  description TEXT,
  created_by  UUID REFERENCES users(id),
  created_at  TIMESTAMP DEFAULT NOW()
);
CREATE INDEX idx_vlogs_company ON vehicle_logs(company_id);
CREATE INDEX idx_vlogs_vehicle ON vehicle_logs(vehicle_id);
```

### 5.16 Table: payments
```sql
CREATE TABLE payments (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id      UUID REFERENCES companies(id) NOT NULL,
  client_id       UUID REFERENCES people(id) NOT NULL,
  invoice_ref     VARCHAR(50),
  invoice_amount  NUMERIC(12,2) NOT NULL,
  amount_received NUMERIC(12,2) DEFAULT 0,
  outstanding     NUMERIC(12,2) NOT NULL,
  payment_date    DATE,
  payment_mode    VARCHAR(30),
  created_by      UUID REFERENCES users(id),
  created_at      TIMESTAMP DEFAULT NOW()
);
CREATE INDEX idx_payments_company ON payments(company_id);
CREATE INDEX idx_payments_client ON payments(client_id);
```

### 5.17 Table: subcontractors
```sql
CREATE TABLE subcontractors (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id  UUID REFERENCES companies(id) NOT NULL,
  firm_name   VARCHAR(150) NOT NULL,
  mobile      VARCHAR(15) NOT NULL,
  email       VARCHAR(100),
  gst_number  VARCHAR(20),
  work_type   VARCHAR(100),
  department  VARCHAR(50),
  address     TEXT,
  is_active   BOOLEAN DEFAULT true,
  created_at  TIMESTAMP DEFAULT NOW()
);
```

### 5.18 Table: work_orders
```sql
CREATE TABLE work_orders (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id        UUID REFERENCES companies(id) NOT NULL,
  wo_no             VARCHAR(20) NOT NULL,
  subcontractor_id  UUID REFERENCES subcontractors(id) NOT NULL,
  wo_date           DATE NOT NULL,
  project_location  VARCHAR(200),
  department        VARCHAR(50),
  scope_of_work     TEXT,
  contract_amount   NUMERIC(15,2) NOT NULL,
  start_date        DATE,
  completion_date   DATE,
  advance_percent   NUMERIC(5,2) DEFAULT 0,
  advance_amount    NUMERIC(12,2) DEFAULT 0,
  created_by        UUID REFERENCES users(id),
  created_at        TIMESTAMP DEFAULT NOW()
);
CREATE INDEX idx_wo_company ON work_orders(company_id);
```

### 5.19 Table: subcontractor_payments
```sql
CREATE TABLE subcontractor_payments (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id        UUID REFERENCES companies(id) NOT NULL,
  subcontractor_id  UUID REFERENCES subcontractors(id) NOT NULL,
  work_order_id     UUID REFERENCES work_orders(id),
  running_bill      NUMERIC(12,2) NOT NULL,
  retention_percent NUMERIC(5,2) DEFAULT 10,
  retention_amount  NUMERIC(12,2) DEFAULT 0,
  tds_percent       NUMERIC(5,2) DEFAULT 2,
  tds_amount        NUMERIC(12,2) DEFAULT 0,
  advance_deducted  NUMERIC(12,2) DEFAULT 0,
  other_deductions  NUMERIC(12,2) DEFAULT 0,
  net_payable       NUMERIC(12,2) NOT NULL,
  payment_date      DATE,
  payment_mode      VARCHAR(30),
  note              TEXT,
  created_by        UUID REFERENCES users(id),
  created_at        TIMESTAMP DEFAULT NOW()
);
```

### 5.20 Table: supervisor_reports
```sql
CREATE TABLE supervisor_reports (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id        UUID REFERENCES companies(id) NOT NULL,
  supervisor_name   VARCHAR(100) NOT NULL,
  report_date       DATE NOT NULL,
  present_count     INTEGER DEFAULT 0,
  absent_count      INTEGER DEFAULT 0,
  halfday_count     INTEGER DEFAULT 0,
  today_progress    INTEGER,
  work_date         DATE,
  work_location     VARCHAR(200),
  total_completed   NUMERIC(10,2),
  total_unit        VARCHAR(20),
  total_target      NUMERIC(10,2),
  problem_location  VARCHAR(200),
  problem_type      VARCHAR(100),
  problem_details   TEXT,
  tomorrow_location VARCHAR(200),
  tomorrow_qty      VARCHAR(100),
  tomorrow_plan     TEXT,
  created_by        UUID REFERENCES users(id),
  created_at        TIMESTAMP DEFAULT NOW()
);
CREATE INDEX idx_supreports_company ON supervisor_reports(company_id);
```

### 5.21 Table: running_bills
```sql
CREATE TABLE running_bills (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id      UUID REFERENCES companies(id) NOT NULL,
  bill_no         VARCHAR(20) NOT NULL,
  client_id       UUID REFERENCES people(id) NOT NULL,
  bill_date       DATE NOT NULL,
  project_name    VARCHAR(200),
  bill_period     VARCHAR(100),
  contract_amount NUMERIC(15,2) NOT NULL,
  work_done_pct   INTEGER NOT NULL,
  bill_amount     NUMERIC(12,2) NOT NULL,
  previous_billed NUMERIC(12,2) DEFAULT 0,
  retention_pct   NUMERIC(5,2) DEFAULT 10,
  retention_amt   NUMERIC(12,2) DEFAULT 0,
  net_payable     NUMERIC(12,2) NOT NULL,
  remarks         TEXT,
  created_by      UUID REFERENCES users(id),
  created_at      TIMESTAMP DEFAULT NOW()
);
```

### 5.22 Table: labour_register
```sql
CREATE TABLE labour_register (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id    UUID REFERENCES companies(id) NOT NULL,
  worker_name   VARCHAR(100) NOT NULL,
  father_name   VARCHAR(100),
  mobile        VARCHAR(15),
  trade         VARCHAR(50),
  daily_wage    NUMERIC(10,2) NOT NULL,
  joining_date  DATE,
  department    VARCHAR(50),
  address       TEXT,
  is_active     BOOLEAN DEFAULT true,
  created_at    TIMESTAMP DEFAULT NOW()
);
```

### 5.23 Table: labour_attendance
```sql
CREATE TABLE labour_attendance (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id    UUID REFERENCES companies(id) NOT NULL,
  worker_id     UUID REFERENCES labour_register(id) NOT NULL,
  month         VARCHAR(7) NOT NULL,
  days_present  INTEGER NOT NULL,
  ot_days       INTEGER DEFAULT 0,
  advance       NUMERIC(10,2) DEFAULT 0,
  net_wage      NUMERIC(10,2) NOT NULL,
  created_at    TIMESTAMP DEFAULT NOW()
);
```

### 5.24 Table: safety_checklists
```sql
CREATE TABLE safety_checklists (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id      UUID REFERENCES companies(id) NOT NULL,
  site_location   VARCHAR(200) NOT NULL,
  check_date      DATE NOT NULL,
  supervisor_name VARCHAR(100) NOT NULL,
  checklist_data  JSONB NOT NULL,    -- stores all checkbox items
  remarks         TEXT,
  compliance_pct  INTEGER,
  created_by      UUID REFERENCES users(id),
  created_at      TIMESTAMP DEFAULT NOW()
);
```

---

## 6. UML DIAGRAMS (Text Representation)

### 6.1 Use Case Diagram — Main Actors

```
                    ┌─────────────────────────────────────────────────────┐
                    │              BS Infra System                        │
                    │                                                     │
  ┌────────┐        │  ┌──────────────┐    ┌──────────────────────┐      │
  │ Boss   │───────►│  │ Boss Dashboard│    │ All 18 Modules       │      │
  └────────┘        │  └──────────────┘    └──────────────────────┘      │
                    │                                                     │
  ┌──────────────┐  │  ┌──────────────┐    ┌──────────────────────┐      │
  │Site Incharge │─►│  │ Projects     │    │ Orders / Store       │      │
  └──────────────┘  │  └──────────────┘    └──────────────────────┘      │
                    │                                                     │
  ┌──────────────┐  │  ┌──────────────┐    ┌──────────────────────┐      │
  │  Supervisor  │─►│  │ Daily Report │    │ Attendance Entry     │      │
  └──────────────┘  │  └──────────────┘    └──────────────────────┘      │
                    │                                                     │
  ┌──────────────┐  │  ┌──────────────┐                                  │
  │ Storekeeper  │─►│  │ Store/Inv    │                                  │
  └──────────────┘  │  └──────────────┘                                  │
                    │                                                     │
  ┌──────────────┐  │  ┌──────────────┐                                  │
  │   Driver     │─►│  │ Vehicle Logs │                                  │
  └──────────────┘  │  └──────────────┘                                  │
                    │                                                     │
  ┌──────────────┐  │  ┌──────────────┐                                  │
  │   Client     │─►│  │ Invoices/RB  │                                  │
  └──────────────┘  │  └──────────────┘                                  │
                    │                                                     │
  ┌──────────────┐  │  ┌──────────────┐                                  │
  │   Supplier   │─►│  │ View POs     │                                  │
  └──────────────┘  │  └──────────────┘                                  │
                    │                                                     │
  ┌──────────────┐  │  ┌──────────────┐                                  │
  │    Admin     │─►│  │ Admin Panel  │                                  │
  └──────────────┘  │  └──────────────┘                                  │
                    └─────────────────────────────────────────────────────┘
```

### 6.2 Entity Relationship Diagram (ERD) — Key Relationships

```
companies ──< users
companies ──< people
companies ──< orders ──> people (supplier)
companies ──< store_inventory
companies ──< material_movements
companies ──< dispatches ──> people (driver)
companies ──< invoices ──> people (client)
invoices ──< invoice_items
companies ──< salary_records ──> people (worker)
companies ──< expenses ──> people (paid_by)
companies ──< projects ──> people (client, incharge)
companies ──< vehicles
companies ──< vehicle_logs ──> vehicles, people (driver)
companies ──< payments ──> people (client)
companies ──< subcontractors
companies ──< work_orders ──> subcontractors
companies ──< subcontractor_payments ──> subcontractors, work_orders
companies ──< supervisor_reports
companies ──< running_bills ──> people (client)
companies ──< labour_register
companies ──< labour_attendance ──> labour_register
companies ──< safety_checklists
```

### 6.3 Sequence Diagram — Purchase Order Flow

```
User          Frontend       Backend API      Database       Supplier
 │                │               │               │              │
 │──Fill PO form─►│               │               │              │
 │                │──POST /orders─►│               │              │
 │                │               │──INSERT order─►│              │
 │                │               │◄──order_id────│              │
 │                │◄──{order}─────│               │              │
 │──Click WA PO──►│               │               │              │
 │                │──Generate WA link             │              │
 │                │──Open wa.me URL──────────────────────────────►│
 │                │               │               │              │
 │──Mark Received►│               │               │              │
 │                │──PATCH /orders/{id}/receive   │              │
 │                │               │──UPDATE order─►│              │
 │                │               │──INSERT store_inventory      │
 │                │               │──INSERT material_movement    │
 │                │◄──{updated}───│               │              │
```

### 6.4 Sequence Diagram — Salary Calculation & Slip

```
Boss/Incharge    Frontend       Backend API      Database       Worker
     │               │               │               │             │
     │──Select Worker►│               │               │             │
     │                │──GET /people/{id}─►│           │             │
     │                │◄──{wage}──────│               │             │
     │──Fill days/OT─►│               │               │             │
     │                │──calcSal()    │               │             │
     │                │◄──net_pay     │               │             │
     │──Save Record──►│               │               │             │
     │                │──POST /salary─►│               │             │
     │                │               │──INSERT salary─►│             │
     │                │◄──{record}────│               │             │
     │──Send WA Slip─►│               │               │             │
     │                │──Generate slip message        │             │
     │                │──Open wa.me/worker_mobile──────────────────►│
```

### 6.5 Class Diagram — Core Entities

```
┌─────────────────────┐     ┌─────────────────────┐
│       Company       │     │        User          │
├─────────────────────┤     ├─────────────────────┤
│ id: UUID            │     │ id: UUID             │
│ name: String        │1   *│ username: String     │
│ subscription: Date  │─────│ password: String     │
│ is_active: Boolean  │     │ role: String         │
└─────────────────────┘     │ company_id: UUID     │
                            └─────────────────────┘

┌─────────────────────┐     ┌─────────────────────┐
│       Person        │     │        Order         │
├─────────────────────┤     ├─────────────────────┤
│ id: UUID            │     │ id: UUID             │
│ name: String        │     │ order_no: String     │
│ mobile: String      │1   *│ supplier: Person     │
│ role: Enum          │─────│ material: String     │
│ department: String  │     │ quantity: Number     │
│ daily_wage: Number  │     │ status: Enum         │
└─────────────────────┘     └─────────────────────┘

┌─────────────────────┐     ┌─────────────────────┐
│   StoreInventory    │     │  MaterialMovement    │
├─────────────────────┤     ├─────────────────────┤
│ material: String    │     │ date: Date           │
│ department: String  │1   *│ material: String     │
│ total_in: Number    │─────│ type: in/out         │
│ dispatched: Number  │     │ quantity: Number     │
│ balance: computed   │     │ by_person: String    │
└─────────────────────┘     └─────────────────────┘
```

---

## 7. API ENDPOINTS

### 7.1 Authentication
```
POST   /api/auth/login          - Login with username/password → JWT token
POST   /api/auth/logout         - Invalidate token
GET    /api/auth/me             - Get current user profile
POST   /api/auth/refresh        - Refresh JWT token
```

### 7.2 People
```
GET    /api/people              - List all people (filter: ?role=worker&dept=LT)
POST   /api/people              - Add new person
GET    /api/people/:id          - Get person by ID
PUT    /api/people/:id          - Update person
DELETE /api/people/:id          - Delete person
```

### 7.3 Orders
```
GET    /api/orders              - List orders (filter: ?status=Pending)
POST   /api/orders              - Create new order
GET    /api/orders/:id          - Get order details
PATCH  /api/orders/:id/receive  - Mark order as received (updates store)
DELETE /api/orders/:id          - Delete order
```

### 7.4 Store
```
GET    /api/store               - Get all inventory items
POST   /api/store/opening       - Add opening stock
GET    /api/store/movements     - Get movement log (filter: ?type=in&material=X)
GET    /api/store/summary       - Get summary metrics (total, ok, low, out)
```

### 7.5 Dispatches
```
GET    /api/dispatches          - List all dispatches
POST   /api/dispatches          - Create dispatch (reduces store balance)
GET    /api/dispatches/:id      - Get dispatch details
```

### 7.6 Invoices
```
GET    /api/invoices            - List invoices
POST   /api/invoices            - Create invoice with line items
GET    /api/invoices/:id        - Get invoice with items
GET    /api/invoices/:id/pdf    - Generate PDF
DELETE /api/invoices/:id        - Delete invoice
```

### 7.7 Salary
```
GET    /api/salary              - List salary records (filter: ?worker=X&month=Y)
POST   /api/salary              - Create salary record
GET    /api/salary/:id          - Get record
GET    /api/salary/summary      - Get totals (paid, advances, workers)
DELETE /api/salary/:id          - Delete record
```

### 7.8 Expenses
```
GET    /api/expenses            - List expenses (filter: ?category=X&dept=Y)
POST   /api/expenses            - Add expense
GET    /api/expenses/summary    - Get totals (total, today, month)
DELETE /api/expenses/:id        - Delete expense
```

### 7.9 Projects
```
GET    /api/projects            - List projects (filter: ?status=Active)
POST   /api/projects            - Create project
GET    /api/projects/:id        - Get project
PUT    /api/projects/:id        - Update project (progress, status)
DELETE /api/projects/:id        - Delete project
```

### 7.10 Vehicles
```
GET    /api/vehicles            - List registered vehicles
POST   /api/vehicles            - Register vehicle
GET    /api/vehicles/logs       - Get all vehicle logs
POST   /api/vehicles/logs       - Add vehicle log
GET    /api/vehicles/summary    - Get totals (expense, fuel, count)
```

### 7.11 Payments
```
GET    /api/payments            - List payment records
POST   /api/payments            - Record payment
GET    /api/payments/summary    - Get totals (invoiced, received, outstanding)
DELETE /api/payments/:id        - Delete record
```

### 7.12 Subcontractors
```
GET    /api/subcontractors              - List subcontractors
POST   /api/subcontractors              - Register subcontractor
GET    /api/subcontractors/work-orders  - List work orders
POST   /api/subcontractors/work-orders  - Create work order
GET    /api/subcontractors/payments     - List payments
POST   /api/subcontractors/payments     - Record payment
```

### 7.13 Supervisor Reports
```
GET    /api/supervisor-reports          - List reports
POST   /api/supervisor-reports          - Submit report
GET    /api/supervisor-reports/:id      - Get report
```

### 7.14 Running Bills
```
GET    /api/running-bills               - List running bills
POST   /api/running-bills               - Create running bill
GET    /api/running-bills/:id           - Get bill
GET    /api/running-bills/:id/pdf       - Generate PDF
```

### 7.15 Labour Register
```
GET    /api/labour                      - List workers
POST   /api/labour                      - Add worker
GET    /api/labour/attendance           - List attendance records
POST   /api/labour/attendance           - Save attendance
GET    /api/labour/muster-roll          - Get muster roll (filter: ?month=X&dept=Y)
```

### 7.16 Material Reconciliation
```
GET    /api/reconciliation              - Get reconciliation report (filter: ?dept=X)
```

### 7.17 Safety Checklists
```
GET    /api/checklists                  - List checklists
POST   /api/checklists                  - Submit checklist
GET    /api/checklists/:id              - Get checklist
```

### 7.18 Boss Dashboard
```
GET    /api/dashboard/summary           - Today's overview metrics
GET    /api/dashboard/alerts            - Active alerts (low stock, delays, overdue)
GET    /api/dashboard/dept-progress     - Department-wise progress
GET    /api/dashboard/expense-breakdown - Expense by category
```

### 7.19 Admin
```
GET    /api/admin/companies             - List all companies
POST   /api/admin/companies             - Create company
PUT    /api/admin/companies/:id         - Update company (subscription)
GET    /api/admin/users                 - List all users
POST   /api/admin/users                 - Create user
PUT    /api/admin/users/:id             - Update user
DELETE /api/admin/users/:id             - Delete user
POST   /api/admin/backup                - Export full data backup
POST   /api/admin/restore               - Import data backup
```

---

## 8. NON-FUNCTIONAL REQUIREMENTS

### 8.1 Performance
- API response time < 500ms for all GET endpoints under normal load
- Page load time < 2 seconds on 4G mobile connection
- Support 50 concurrent users per company instance
- Database queries optimized with indexes on company_id, date, status fields

### 8.2 Security
- All passwords hashed with bcrypt (salt rounds: 12)
- JWT tokens expire in 8 hours; refresh tokens in 30 days
- All API endpoints require valid JWT (except /auth/login)
- Role-based access control enforced at API middleware level
- SQL injection prevention via parameterized queries (pg library)
- XSS prevention via input sanitization
- HTTPS enforced in production
- Rate limiting: 100 requests/minute per IP

### 8.3 Reliability
- 99.5% uptime SLA
- Automated daily database backups
- Manual backup/restore via Admin Panel
- Data validation on both frontend and backend

### 8.4 Usability
- Mobile-first responsive design (min 320px)
- Bilingual UI: English labels with Hindi context
- Toast notifications for all user actions
- Auto-save indicator
- Sticky navigation header

### 8.5 Scalability
- Multi-tenant architecture (company_id on all tables)
- Horizontal scaling via load balancer
- Redis for session management and caching
- Database connection pooling (pg-pool)

### 8.6 Maintainability
- RESTful API design
- Modular backend (one router per module)
- Environment-based configuration (.env)
- Structured logging (Winston)
- Error handling middleware

---

## 9. USE CASES

### UC-01: Add New Worker to People Directory
**Actor:** Boss / Site Incharge  
**Precondition:** User is logged in with appropriate role  
**Main Flow:**
1. User navigates to People tab
2. User fills: Name, Mobile, Role=Worker, Department, Daily Wage, Join Date
3. User clicks "Add Person"
4. System validates mobile format (91XXXXXXXXXX)
5. System saves person to database
6. System shows toast "Added: [Name]"
7. Person appears in directory and all worker dropdowns

**Alternate Flow (Invalid Mobile):**
- Step 4: System shows "Naam aur mobile bharo!" toast
- Flow ends, form not cleared

---

### UC-02: Place Purchase Order and Send to Supplier
**Actor:** Boss / Site Incharge / Storekeeper  
**Precondition:** Supplier exists in People directory  
**Main Flow:**
1. User navigates to Orders/PO tab
2. User selects Supplier from dropdown
3. User selects Material from master list (or enters custom)
4. User fills: Qty, Unit, Rate, Delivery Date, Department, Instructions
5. User clicks "Order Place Karo"
6. System creates order with status=Pending, auto-generates ORD-N
7. User clicks "WhatsApp PO"
8. System generates PO text with all details
9. System opens wa.me link with supplier's mobile and PO text
10. Supplier receives PO on WhatsApp

**Alternate Flow (No Supplier Mobile):**
- Step 9: System shows "Supplier mobile nahi hai!" toast

---

### UC-03: Receive Material and Update Store
**Actor:** Storekeeper / Site Incharge  
**Precondition:** Order exists with status=Pending  
**Main Flow:**
1. User navigates to Orders/PO tab
2. User finds order in Orders List
3. User clicks "Receive" button on the order row
4. System updates order status to Received
5. System adds quantity to store_inventory (creates or updates record)
6. System creates material_movement record (type=in)
7. System shows toast "[Material] store mein aaya!"
8. Store inventory balance updates automatically

---

### UC-04: Dispatch Material to Site
**Actor:** Storekeeper / Site Incharge / Site Engineer  
**Precondition:** Material available in store with balance > 0  
**Main Flow:**
1. User navigates to Site tab
2. User selects Material from dropdown (shows available qty)
3. User fills: Site Location, Quantity, Driver, Date
4. User clicks "Dispatch Karo"
5. System validates quantity ≤ available balance
6. System reduces store balance
7. System creates dispatch record
8. System creates material_movement record (type=out)
9. User clicks "Driver ko WhatsApp karo"
10. System generates dispatch message and opens wa.me for driver

**Alternate Flow (Insufficient Stock):**
- Step 5: System shows "Sirf [N] [unit] available!" toast

---

### UC-05: Generate GST Invoice for Client
**Actor:** Boss / Site Incharge  
**Precondition:** Client exists in People directory  
**Main Flow:**
1. User navigates to Invoice tab
2. User selects Client, fills Invoice Date, Project, Work Period
3. User fills line items: Description, Qty, Rate
4. User adds more items if needed (Add Item button)
5. User selects GST % (0/5/12/18)
6. System auto-calculates Total Amount
7. User clicks "Invoice Generate Karo"
8. System generates formatted invoice preview with INV-XXXXX number
9. User clicks "WhatsApp" to send to client
10. System opens wa.me with invoice summary

---

### UC-06: Calculate and Record Worker Salary
**Actor:** Boss / Site Incharge  
**Precondition:** Worker exists in People directory with daily wage set  
**Main Flow:**
1. User navigates to Salary tab
2. User selects Worker (daily wage auto-fills)
3. User fills: Month, Days Present, OT Days, Advance, Deductions
4. System auto-calculates Net Payable in real-time
5. User clicks "Record Karo"
6. System saves salary record
7. User clicks "Salary Slip WhatsApp karo"
8. System generates salary slip message
9. System opens wa.me with worker's mobile

---

### UC-07: Submit Supervisor Daily Report
**Actor:** Supervisor / Site Incharge  
**Precondition:** User is logged in  
**Main Flow:**
1. User navigates to Supervisor tab
2. User fills: Supervisor Name, Report Date
3. User fills Attendance: Present, Absent, Half Day
4. User fills Today's Work: Progress %, Location
5. User fills Total Progress: Completed qty, Unit, Target
6. User fills Problems: Location, Type, Details
7. User fills Tomorrow's Plan: Location, Qty, Details
8. User clicks "Submit Report"
9. System saves report
10. User clicks "Boss ko WhatsApp Report"
11. System generates comprehensive report message
12. System opens wa.me with Boss's mobile

---

### UC-08: Track Subcontractor Payment with TDS & Retention
**Actor:** Boss / Site Incharge  
**Precondition:** Subcontractor registered, Work Order created  
**Main Flow:**
1. User navigates to Subcontractor tab → Payment Track
2. User selects Subcontractor
3. System loads associated Work Orders
4. User selects Work Order
5. User fills: Running Bill amount, Retention %, TDS %
6. User fills: Advance Deduction, Other Deductions
7. System auto-calculates Net Payable
8. User fills: Payment Date, Mode, Note
9. User clicks "Payment Record Karo"
10. System saves payment record
11. User clicks "Payment Slip WhatsApp karo"
12. System sends payment slip to subcontractor

---

### UC-09: View Boss Dashboard
**Actor:** Boss only  
**Precondition:** Data exists in system  
**Main Flow:**
1. User navigates to Boss tab
2. System loads today's overview: Present workers, Active orders, Today's expense, Outstanding
3. System shows department-wise progress bars
4. System shows alerts: low stock, delayed projects, overdue payments
5. System shows outstanding payments table
6. System shows expense breakdown by category
7. User clicks "Sabko Daily Summary WhatsApp Karo"
8. System generates summary message
9. System shows WhatsApp links for all people

---

### UC-10: Safety Checklist Submission
**Actor:** Supervisor / Site Engineer  
**Precondition:** User is logged in  
**Main Flow:**
1. User navigates to Checklist tab
2. User fills: Site Location, Date, Supervisor Name
3. User checks PPE items (Yes/No/NA): Helmet, Belt, Shoes, Gloves, Eye Protection, Jacket, First Aid
4. User checks Site Conditions: Barricading, Warning Signs, Excavation, Electrical Isolation, Fire Extinguisher, Emergency Contact
5. User fills Remarks
6. User clicks "Checklist Submit Karo"
7. System calculates compliance score
8. System saves checklist
9. User clicks "Boss ko WhatsApp Bhejo"
10. System sends checklist summary to Boss

---

## 10. TEST CASES

### 10.1 Authentication Tests

| TC-ID | Test Case | Input | Expected Output | Status |
|-------|-----------|-------|-----------------|--------|
| TC-AUTH-01 | Valid login | username: boss, password: correct | JWT token returned, redirect to dashboard | PASS |
| TC-AUTH-02 | Invalid password | username: boss, password: wrong | 401 Unauthorized, "Invalid credentials" | PASS |
| TC-AUTH-03 | Non-existent user | username: nobody | 401 Unauthorized | PASS |
| TC-AUTH-04 | Expired token | Old JWT | 401 Unauthorized, "Token expired" | PASS |
| TC-AUTH-05 | Missing token | No Authorization header | 401 Unauthorized | PASS |
| TC-AUTH-06 | Role access control | Worker accessing Boss Dashboard | 403 Forbidden | PASS |

### 10.2 People Module Tests

| TC-ID | Test Case | Input | Expected Output |
|-------|-----------|-------|-----------------|
| TC-PPL-01 | Add valid person | All fields filled correctly | Person saved, toast shown, appears in list |
| TC-PPL-02 | Add without name | Name empty | Toast "Naam aur mobile bharo!" |
| TC-PPL-03 | Add without mobile | Mobile empty | Toast "Naam aur mobile bharo!" |
| TC-PPL-04 | Filter by role | Click "Worker" filter | Only workers shown |
| TC-PPL-05 | Delete person | Click trash icon, confirm | Person removed from list |
| TC-PPL-06 | WhatsApp link | Click WA button | Opens wa.me/[mobile] |
| TC-PPL-07 | Supplier in Order dropdown | Add supplier, go to Orders | Supplier appears in dropdown |

### 10.3 Orders Module Tests

| TC-ID | Test Case | Input | Expected Output |
|-------|-----------|-------|-----------------|
| TC-ORD-01 | Place valid order | All fields filled | Order created, ORD-N generated |
| TC-ORD-02 | Place without material | Material empty | Toast "Material aur quantity bharo!" |
| TC-ORD-03 | Place without qty | Qty = 0 | Toast "Material aur quantity bharo!" |
| TC-ORD-04 | Receive order | Click Receive | Status → Received, store updated |
| TC-ORD-05 | Store updated on receive | Receive 50 Nos | Store shows 50 Nos balance |
| TC-ORD-06 | Movement log on receive | Receive order | IN movement recorded |
| TC-ORD-07 | Filter Pending | Click Pending tab | Only pending orders shown |
| TC-ORD-08 | PO WhatsApp | Click WhatsApp PO | PO text generated, wa.me link shown |

### 10.4 Store Module Tests

| TC-ID | Test Case | Input | Expected Output |
|-------|-----------|-------|-----------------|
| TC-STR-01 | Add opening stock | 100 Nos of Pole | Balance = 100 |
| TC-STR-02 | Low stock alert | Balance < 25% | Alert banner shown, status = Low |
| TC-STR-03 | Out of stock | Balance = 0 | Status = Out, red badge |
| TC-STR-04 | Movement IN | Receive order | IN movement in log |
| TC-STR-05 | Movement OUT | Dispatch material | OUT movement in log |
| TC-STR-06 | Filter by material | Select material in filter | Only that material's movements shown |
| TC-STR-07 | History button | Click History | Movement log filtered to that material |

### 10.5 Dispatch Tests

| TC-ID | Test Case | Input | Expected Output |
|-------|-----------|-------|-----------------|
| TC-DSP-01 | Valid dispatch | All fields, qty ≤ available | Dispatch saved, store reduced |
| TC-DSP-02 | Over-dispatch | Qty > available | Toast "Sirf [N] available!" |
| TC-DSP-03 | Missing location | Location empty | Toast "Sab fields bharo!" |
| TC-DSP-04 | Driver WA message | Click WA button | Message generated with driver mobile |

### 10.6 Salary Tests

| TC-ID | Test Case | Input | Expected Output |
|-------|-----------|-------|-----------------|
| TC-SAL-01 | Basic salary calc | 26 days × Rs.500 | Net = Rs.13,000 |
| TC-SAL-02 | With OT | 26 days + 2 OT × Rs.500 | Net = Rs.13,000 + Rs.1,500 = Rs.14,500 |
| TC-SAL-03 | With advance | Net Rs.14,500 - Advance Rs.2,000 | Net = Rs.12,500 |
| TC-SAL-04 | No worker selected | Click Record | Toast "Worker select karo!" |
| TC-SAL-05 | Salary slip WA | Click WA button | Slip message generated |

### 10.7 Subcontractor Payment Tests

| TC-ID | Test Case | Input | Expected Output |
|-------|-----------|-------|-----------------|
| TC-SUB-01 | Net payable calc | Bill=100000, Ret=10%, TDS=2% | Net = 100000 - 10000 - 2000 = 88000 |
| TC-SUB-02 | With advance deduction | Net=88000, Adv=10000 | Net = 78000 |
| TC-SUB-03 | WO advance calc | Contract=500000, Adv%=10 | Advance = Rs.50,000 |
| TC-SUB-04 | Work order WA | Click WA button | WO message generated |

### 10.8 Boss Dashboard Tests

| TC-ID | Test Case | Input | Expected Output |
|-------|-----------|-------|-----------------|
| TC-BSS-01 | Today's expense | Add expense today | Dashboard shows correct total |
| TC-BSS-02 | Outstanding | Add payment with outstanding | Dashboard shows outstanding |
| TC-BSS-03 | Low stock alert | Store item goes low | Alert appears in Boss dashboard |
| TC-BSS-04 | Delayed project | Project past deadline < 100% | Delayed alert shown |
| TC-BSS-05 | Worker access | Worker tries Boss tab | 403 / tab hidden |

---

*End of SRS Document*  
*BS Infra Management System v5 — Complete Software Requirements Specification*  
*Version 1.0 | May 12, 2026*
