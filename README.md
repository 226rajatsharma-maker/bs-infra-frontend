# BS Infra Management System v5
## Complete Infrastructure Construction ERP

---

## 📋 Project Overview

BS Infra is a full-stack web-based ERP system designed for Indian infrastructure construction companies. It manages all aspects of construction operations including people, materials, orders, invoices, salary, expenses, projects, vehicles, payments, subcontractors, and site activities.

### Key Features
- **18 Functional Modules** covering all construction operations
- **Multi-role Authentication** (10 user roles with granular permissions)
- **Real-time Inventory Tracking** with low-stock alerts
- **WhatsApp & Email Integration** for PO, invoices, salary slips, reports
- **Financial Management** (GST invoices, running bills, TDS, retention)
- **Multi-department Support** (LT/HT Line, Water, Sewer, Gas, Crusher)
- **Mobile-responsive** bilingual UI (English/Hindi)

---

## 📁 Project Structure

```
BS INFRA/
├── BSInfra_v5.html          # Frontend (Single-page HTML app)
├── docs/
│   ├── SRS_BSInfra.md       # ✅ Complete Software Requirements Specification
│   └── Backend_Implementation_Plan.md  # Backend architecture guide
├── backend/
│   ├── src/
│   │   ├── app.js           # ✅ Express app setup
│   │   ├── server.js        # ✅ Server entry point
│   │   ├── config/
│   │   │   └── database.js  # ✅ PostgreSQL connection
│   │   ├── utils/
│   │   │   ├── logger.js    # ✅ Winston logger
│   │   │   └── constants.js # ✅ Roles, departments, materials
│   │   ├── middleware/      # Auth, RBAC, error handling
│   │   ├── models/          # Database models
│   │   ├── routes/          # API routes (18 modules)
│   │   ├── controllers/     # Business logic
│   │   ├── services/        # Email, WhatsApp, PDF
│   │   └── validators/      # Input validation
│   ├── migrations/          # Database schema SQL files
│   ├── seeds/               # Master data (materials, demo)
│   ├── tests/               # Unit & integration tests
│   ├── package.json
│   ├── .env.example
│   └── docker-compose.yml   # PostgreSQL + Redis
└── README.md                # This file
```

---

## 📚 Documentation Completed

### ✅ SRS Document (`docs/SRS_BSInfra.md`)
**Sections Completed:**
1. **Introduction** - Purpose, scope, definitions, tech stack
2. **Overall Description** - Product perspective, functions, user classes
3. **User Roles & Permissions** - 10 roles with detailed permission matrix
4. **Functional Requirements** - All 18 modules with FR-XXX-NN format
   - People Management (FR-PPL-01 to FR-PPL-09)
   - Orders/PO (FR-ORD-01 to FR-ORD-11)
   - Store/Inventory (FR-STR-01 to FR-STR-10)
   - Site Dispatch (FR-DSP-01 to FR-DSP-06)
   - Invoice (FR-INV-01 to FR-INV-09)
   - Salary (FR-SAL-01 to FR-SAL-07)
   - Expense (FR-EXP-01 to FR-EXP-05)
   - Projects (FR-PRJ-01 to FR-PRJ-04)
   - Vehicle (FR-VEH-01 to FR-VEH-06)
   - Client Payments (FR-PAY-01 to FR-PAY-06)
   - Subcontractor (FR-SUB-01 to FR-SUB-09)
   - WhatsApp Hub (FR-WA-01 to FR-WA-08)
   - Supervisor Entry (FR-SUP-01 to FR-SUP-08)
   - Running Bill (FR-RB-01 to FR-RB-07)
   - Labour Register (FR-LBR-01 to FR-LBR-07)
   - Material Reconciliation (FR-MRC-01 to FR-MRC-05)
   - Safety Checklist (FR-CKL-01 to FR-CKL-07)
   - Boss Dashboard (FR-BSS-01 to FR-BSS-06)

5. **Database Schema** - 24 tables with complete SQL definitions
   - users, companies, people, materials
   - orders, store_inventory, material_movements, dispatches
   - invoices, invoice_items, salary_records, expenses
   - projects, vehicles, vehicle_logs, payments
   - subcontractors, work_orders, subcontractor_payments
   - supervisor_reports, running_bills
   - labour_register, labour_attendance, safety_checklists

6. **UML Diagrams** - Text-based diagrams
   - Use Case Diagram (all actors)
   - Entity Relationship Diagram (ERD)
   - Sequence Diagrams (PO flow, Salary flow)
   - Class Diagram (core entities)

7. **API Endpoints** - Complete REST API specification
   - 19 route groups with 80+ endpoints
   - Authentication, People, Orders, Store, Dispatches
   - Invoices, Salary, Expenses, Projects, Vehicles
   - Payments, Subcontractors, Supervisor, Running Bills
   - Labour, Reconciliation, Checklists, Dashboard, Admin

8. **Non-Functional Requirements**
   - Performance (< 500ms API, < 2s page load)
   - Security (bcrypt, JWT, RBAC, rate limiting)
   - Reliability (99.5% uptime, daily backups)
   - Usability (mobile-first, bilingual)
   - Scalability (multi-tenant, Redis cache)

9. **Use Cases** - 10 detailed use cases with flows
   - UC-01: Add New Worker
   - UC-02: Place PO and Send to Supplier
   - UC-03: Receive Material and Update Store
   - UC-04: Dispatch Material to Site
   - UC-05: Generate GST Invoice
   - UC-06: Calculate Worker Salary
   - UC-07: Submit Supervisor Daily Report
   - UC-08: Track Subcontractor Payment
   - UC-09: View Boss Dashboard
   - UC-10: Safety Checklist Submission

10. **Test Cases** - 50+ test cases across 8 modules
    - Authentication (6 tests)
    - People (7 tests)
    - Orders (8 tests)
    - Store (7 tests)
    - Dispatch (4 tests)
    - Salary (5 tests)
    - Subcontractor (4 tests)
    - Boss Dashboard (5 tests)

---

## 🛠️ Backend Implementation Status

### ✅ Completed
- [x] Project structure setup
- [x] Express app configuration (`app.js`)
- [x] Server entry point (`server.js`)
- [x] PostgreSQL connection (`config/database.js`)
- [x] Winston logger (`utils/logger.js`)
- [x] Constants (roles, departments, materials, permissions)
- [x] Environment configuration (`.env.example`)
- [x] Docker Compose (PostgreSQL + Redis)
- [x] Package.json with all dependencies

### 🚧 In Progress (Next Steps)
- [ ] Middleware (auth, roleCheck, errorHandler, validator)
- [ ] Models (24 database models)
- [ ] Routes (18 route files)
- [ ] Controllers (18 controller files)
- [ ] Services (email, WhatsApp, PDF, backup)
- [ ] Validators (input validation per module)
- [ ] Database migrations (24 SQL files)
- [ ] Seed data (materials master, demo data)
- [ ] Unit tests (Jest + Supertest)
- [ ] Integration tests

---

## 🚀 Quick Start

### Prerequisites
- Node.js 16+ and npm
- PostgreSQL 15+
- Redis 7+
- Docker & Docker Compose (optional)

### Installation

1. **Clone/Navigate to project**
   ```bash
   cd "C:\Users\asus\OneDrive\Desktop\BS INFRA"
   ```

2. **Backend Setup**
   ```bash
   cd backend
   npm install
   ```

3. **Environment Configuration**
   ```bash
   cp .env.example .env
   # Edit .env with your database credentials
   ```

4. **Start Database (Docker)**
   ```bash
   docker-compose up -d
   ```

5. **Run Migrations**
   ```bash
   npm run migrate
   ```

6. **Seed Master Data**
   ```bash
   npm run seed
   ```

7. **Start Backend Server**
   ```bash
   npm run dev
   ```

8. **Open Frontend**
   - Open `BSInfra_v5.html` in browser
   - Or serve via: `npx http-server -p 3000`

---

## 📊 System Architecture

```
┌─────────────┐
│   Browser   │ (BSInfra_v5.html)
└──────┬──────┘
       │ HTTP/REST
       ▼
┌─────────────┐
│  Express.js │ (Node.js Backend)
│   API Layer │
└──────┬──────┘
       │
       ├──────► PostgreSQL (Main Database)
       ├──────► Redis (Sessions/Cache)
       ├──────► WhatsApp API (wa.me links)
       └──────► SMTP (Email via Nodemailer)
```

---

## 👥 User Roles

| Role | Access Level | Key Functions |
|------|-------------|---------------|
| **Admin** | Super | User management, subscription, all data |
| **Boss** | Full | Dashboard, all reports, approvals |
| **Site Incharge** | High | Projects, dispatch, supervisor reports |
| **Site Engineer** | High | Technical entries, material, checklist |
| **Supervisor** | Medium | Daily entry, attendance, progress |
| **Worker** | Low | View own salary slip |
| **Driver** | Low | View dispatch, vehicle logs |
| **Storekeeper** | Medium | Store IN/OUT, inventory |
| **Supplier** | External | View POs sent to them |
| **Client** | External | View invoices, running bills, payments |

---

## 📦 Modules Overview

1. **People** - Directory of all staff, suppliers, clients
2. **Orders/PO** - Purchase orders with WhatsApp/Email
3. **Store** - Inventory tracking with alerts
4. **Site Dispatch** - Material dispatch to sites
5. **Invoice** - GST invoices with line items
6. **Salary** - Worker salary with OT, advance, deductions
7. **Expense** - Category-wise expense tracking
8. **Projects** - Timeline, progress, deadline management
9. **Vehicle** - Fuel, maintenance, trip logs
10. **Payments** - Client payment tracking, outstanding
11. **Subcontractor** - Work orders, payments with TDS/retention
12. **WhatsApp Hub** - Daily reports, alerts, reminders
13. **Supervisor** - Daily attendance, progress, problems
14. **Running Bill** - Progressive billing to clients
15. **Labour Register** - Muster roll, wage slips
16. **Material Recon** - Ordered vs Received vs Used
17. **Safety Checklist** - Daily PPE and site verification
18. **Boss Dashboard** - Company-wide overview

---

## 🧪 Testing

```bash
# Run all tests
npm test

# Run with coverage
npm run test:coverage

# Watch mode
npm run test:watch

# Specific module
npm test -- people.test.js
```

---

## 📝 API Documentation

Base URL: `http://localhost:5000/api`

### Authentication
- `POST /auth/login` - Login
- `POST /auth/logout` - Logout
- `GET /auth/me` - Get current user

### Example: Get All People
```bash
curl -X GET http://localhost:5000/api/people \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### Example: Create Order
```bash
curl -X POST http://localhost:5000/api/orders \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "supplier_id": "uuid",
    "material_name": "11kV H-Beam Pole",
    "quantity": 50,
    "unit": "Nos",
    "rate": 5000,
    "department": "LT/HT Line"
  }'
```

Full API documentation: See `docs/SRS_BSInfra.md` Section 7

---

## 🔒 Security Features

- **Password Hashing**: bcrypt with 12 salt rounds
- **JWT Authentication**: 8-hour access tokens, 30-day refresh tokens
- **Role-Based Access Control**: Granular permissions per role
- **Rate Limiting**: 100 requests/minute per IP
- **SQL Injection Prevention**: Parameterized queries
- **XSS Prevention**: Input sanitization
- **HTTPS**: Enforced in production
- **Helmet.js**: Security headers

---

## 📈 Performance Optimizations

- Database indexes on company_id, date, status fields
- Redis caching for frequently accessed data
- Connection pooling (2-10 connections)
- Lazy loading of sections in frontend
- Debounced search inputs
- Table row limiting (50 max for large datasets)

---

## 🤝 Contributing

This is a proprietary system for BS Infra. For internal development:

1. Create feature branch: `git checkout -b feature/module-name`
2. Commit changes: `git commit -m "Add feature"`
3. Push branch: `git push origin feature/module-name`
4. Create Pull Request

---

## 📞 Support

For technical support or queries:
- **Email**: support@bsinfra.com
- **Phone**: +91-XXXXXXXXXX
- **Documentation**: `docs/SRS_BSInfra.md`

---

## 📄 License

Proprietary - BS Infra Construction © 2026

---

**Version**: 5.0.0  
**Last Updated**: May 12, 2026  
**Status**: ✅ SRS Complete | 🚧 Backend In Progress
