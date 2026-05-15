# Backend Implementation Plan
# BS Infra Management System v5

**Document Version:** 1.0  
**Date:** May 12, 2026  
**Technology:** Node.js + Express.js + PostgreSQL + Redis

---

## TABLE OF CONTENTS

1. Project Structure
2. Environment Setup
3. Database Setup
4. Authentication & Middleware
5. Module Implementation Order
6. Testing Strategy
7. Deployment Guide

---

## 1. PROJECT STRUCTURE

```
bs-infra-backend/
├── src/
│   ├── config/
│   │   ├── database.js          # PostgreSQL connection
│   │   ├── redis.js             # Redis connection
│   │   └── env.js               # Environment variables
│   ├── middleware/
│   │   ├── auth.js              # JWT verification
│   │   ├── roleCheck.js         # Role-based access control
│   │   ├── errorHandler.js      # Global error handler
│   │   ├── validator.js         # Input validation
│   │   └── rateLimiter.js       # Rate limiting
│   ├── models/
│   │   ├── User.js
│   │   ├── Company.js
│   │   ├── Person.js
│   │   ├── Order.js
│   │   ├── StoreInventory.js
│   │   ├── MaterialMovement.js
│   │   ├── Dispatch.js
│   │   ├── Invoice.js
│   │   ├── SalaryRecord.js
│   │   ├── Expense.js
│   │   ├── Project.js
│   │   ├── Vehicle.js
│   │   ├── VehicleLog.js
│   │   ├── Payment.js
│   │   ├── Subcontractor.js
│   │   ├── WorkOrder.js
│   │   ├── SubcontractorPayment.js
│   │   ├── SupervisorReport.js
│   │   ├── RunningBill.js
│   │   ├── LabourRegister.js
│   │   ├── LabourAttendance.js
│   │   └── SafetyChecklist.js
│   ├── routes/
│   │   ├── auth.routes.js
│   │   ├── people.routes.js
│   │   ├── orders.routes.js
│   │   ├── store.routes.js
│   │   ├── dispatches.routes.js
│   │   ├── invoices.routes.js
│   │   ├── salary.routes.js
│   │   ├── expenses.routes.js
│   │   ├── projects.routes.js
│   │   ├── vehicles.routes.js
│   │   ├── payments.routes.js
│   │   ├── subcontractors.routes.js
│   │   ├── supervisor.routes.js
│   │   ├── runningBills.routes.js
│   │   ├── labour.routes.js
│   │   ├── reconciliation.routes.js
│   │   ├── checklists.routes.js
│   │   ├── dashboard.routes.js
│   │   └── admin.routes.js
│   ├── controllers/
│   │   ├── authController.js
│   │   ├── peopleController.js
│   │   ├── ordersController.js
│   │   ├── storeController.js
│   │   ├── dispatchesController.js
│   │   ├── invoicesController.js
│   │   ├── salaryController.js
│   │   ├── expensesController.js
│   │   ├── projectsController.js
│   │   ├── vehiclesController.js
│   │   ├── paymentsController.js
│   │   ├── subcontractorsController.js
│   │   ├── supervisorController.js
│   │   ├── runningBillsController.js
│   │   ├── labourController.js
│   │   ├── reconciliationController.js
│   │   ├── checklistsController.js
│   │   ├── dashboardController.js
│   │   └── adminController.js
│   ├── services/
│   │   ├── emailService.js       # Nodemailer
│   │   ├── whatsappService.js    # WhatsApp link generation
│   │   ├── pdfService.js         # PDF generation
│   │   └── backupService.js      # Data backup/restore
│   ├── utils/
│   │   ├── logger.js             # Winston logger
│   │   ├── helpers.js            # Common utilities
│   │   └── constants.js          # Constants (roles, departments, etc.)
│   ├── validators/
│   │   ├── authValidator.js
│   │   ├── peopleValidator.js
│   │   ├── ordersValidator.js
│   │   └── ... (one per module)
│   ├── app.js                    # Express app setup
│   └── server.js                 # Server entry point
├── tests/
│   ├── unit/
│   │   ├── auth.test.js
│   │   ├── people.test.js
│   │   └── ... (one per module)
│   ├── integration/
│   │   ├── orders.test.js
│   │   ├── store.test.js
│   │   └── ...
│   └── setup.js                  # Test database setup
├── migrations/
│   ├── 001_create_companies.sql
│   ├── 002_create_users.sql
│   ├── 003_create_people.sql
│   ├── 004_create_materials.sql
│   ├── 005_create_orders.sql
│   └── ... (one per table)
├── seeds/
│   ├── materials.sql             # 90+ materials master data
│   └── demo_data.sql             # Demo company & users
├── .env.example
├── .gitignore
├── package.json
├── README.md
└── docker-compose.yml            # PostgreSQL + Redis
```

---

## 2. ENVIRONMENT SETUP

### 2.1 package.json
```json
{
  "name": "bs-infra-backend",
  "version": "1.0.0",
  "description": "BS Infra Management System Backend API",
  "main": "src/server.js",
  "scripts": {
    "start": "node src/server.js",
    "dev": "nodemon src/server.js",
    "test": "jest --coverage",
    "test:watch": "jest --watch",
    "migrate": "node scripts/migrate.js",
    "seed": "node scripts/seed.js"
  },
  "dependencies": {
    "express": "^4.18.2",
    "pg": "^8.11.0",
    "pg-pool": "^3.6.0",
    "redis": "^4.6.7",
    "bcrypt": "^5.1.0",
    "jsonwebtoken": "^9.0.0",
    "dotenv": "^16.0.3",
    "cors": "^2.8.5",
    "helmet": "^7.0.0",
    "express-rate-limit": "^6.7.0",
    "express-validator": "^7.0.1",
    "winston": "^3.9.0",
    "nodemailer": "^6.9.3",
    "puppeteer": "^20.7.2",
    "pdfkit": "^0.13.0",
    "uuid": "^9.0.0",
    "date-fns": "^2.30.0"
  },
  "devDependencies": {
    "nodemon": "^2.0.22",
    "jest": "^29.5.0",
    "supertest": "^6.3.3",
    "eslint": "^8.42.0"
  }
}
```

### 2.2 .env.example
```env
# Server
NODE_ENV=development
PORT=5000
API_PREFIX=/api

# Database
DB_HOST=localhost
DB_PORT=5432
DB_NAME=bs_infra
DB_USER=postgres
DB_PASSWORD=your_password
DB_POOL_MIN=2
DB_POOL_MAX=10

# Redis
REDIS_HOST=localhost
REDIS_PORT=6379
REDIS_PASSWORD=

# JWT
JWT_SECRET=your_super_secret_jwt_key_change_in_production
JWT_EXPIRES_IN=8h
JWT_REFRESH_SECRET=your_refresh_secret
JWT_REFRESH_EXPIRES_IN=30d

# Email (SMTP)
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your_email@gmail.com
SMTP_PASSWORD=your_app_password
SMTP_FROM=BS Infra <noreply@bsinfra.com>

# WhatsApp
WHATSAPP_API_URL=https://wa.me/

# Rate Limiting
RATE_LIMIT_WINDOW_MS=60000
RATE_LIMIT_MAX_REQUESTS=100

# Logging
LOG_LEVEL=info
LOG_FILE=logs/app.log

# Admin
ADMIN_USERNAME=admin
ADMIN_PASSWORD=Admin@123
```

### 2.3 docker-compose.yml
```yaml
version: '3.8'

services:
  postgres:
    image: postgres:15-alpine
    container_name: bs_infra_db
    environment:
      POSTGRES_DB: bs_infra
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: postgres123
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data
      - ./migrations:/docker-entrypoint-initdb.d
    restart: unless-stopped

  redis:
    image: redis:7-alpine
    container_name: bs_infra_redis
    ports:
      - "6379:6379"
    volumes:
      - redis_data:/data
    restart: unless-stopped

volumes:
  postgres_data:
  redis_data:
```

---

## 3. DATABASE SETUP

### 3.1 Database Connection (src/config/database.js)
```javascript
const { Pool } = require('pg');
const logger = require('../utils/logger');

const pool = new Pool({
  host: process.env.DB_HOST,
  port: process.env.DB_PORT,
  database: process.env.DB_NAME,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  min: parseInt(process.env.DB_POOL_MIN) || 2,
  max: parseInt(process.env.DB_POOL_MAX) || 10,
  idleTimeoutMillis: 30000,
  connectionTimeoutMillis: 2000,
});

pool.on('connect', () => {
  logger.info('Database connected');
});

pool.on('error', (err) => {
  logger.error('Unexpected database error', err);
  process.exit(-1);
});

module.exports = {
  query: (text, params) => pool.query(text, params),
  getClient: () => pool.connect(),
  pool
};
```

### 3.2 Redis Connection (src/config/redis.js)
```javascript
const redis = require('redis');
const logger = require('../utils/logger');

const client = redis.createClient({
  socket: {
    host: process.env.REDIS_HOST,
    port: process.env.REDIS_PORT
  },
  password: process.env.REDIS_PASSWORD || undefined
});

client.on('connect', () => {
  logger.info('Redis connected');
});

client.on('error', (err) => {
  logger.error('Redis error:', err);
});

client.connect();

module.exports = client;
```

### 3.3 Migration Script (scripts/migrate.js)
```javascript
const fs = require('fs');
const path = require('path');
const db = require('../src/config/database');
const logger = require('../src/utils/logger');

async function runMigrations() {
  const migrationsDir = path.join(__dirname, '../migrations');
  const files = fs.readdirSync(migrationsDir).sort();

  logger.info(`Found ${files.length} migration files`);

  for (const file of files) {
    if (!file.endsWith('.sql')) continue;
    
    const filePath = path.join(migrationsDir, file);
    const sql = fs.readFileSync(filePath, 'utf8');
    
    try {
      await db.query(sql);
      logger.info(`✓ Executed: ${file}`);
    } catch (error) {
      logger.error(`✗ Failed: ${file}`, error);
      throw error;
    }
  }

  logger.info('All migrations completed successfully');
  process.exit(0);
}

runMigrations().catch(err => {
  logger.error('Migration failed:', err);
  process.exit(1);
});
```
