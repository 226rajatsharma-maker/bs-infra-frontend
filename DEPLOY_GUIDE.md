# BS Infra — Manual Deployment Guide
# Frontend → Vercel | Backend → Railway | Database → Neon

---

## OVERVIEW

| Part       | Service  | Free? | URL you'll get                        |
|------------|----------|-------|---------------------------------------|
| Frontend   | Vercel   | ✅    | https://bs-infra.vercel.app           |
| Backend    | Railway  | ✅    | https://bs-infra-backend.railway.app  |
| Database   | Neon     | ✅    | postgresql://...neon.tech/bs_infra    |

---

## PART 1 — DATABASE SETUP (Neon.tech) — 5 minutes

1. Go to https://neon.tech → click "Sign Up" (use Google)

2. Click "New Project"
   - Name: bs-infra
   - Region: pick closest to you (e.g. Asia Pacific)
   - Click "Create Project"

3. You'll see a connection string like:
   postgresql://alex:AbcXyz@ep-cool-name-123.ap-southeast-1.aws.neon.tech/neondb?sslmode=require

4. SAVE THIS STRING — you need it in the next steps.

5. Click "SQL Editor" in the left sidebar.
   Copy-paste and run each migration file one by one:
   - Open: backend/migrations/001_create_companies.sql → paste → Run
   - Open: backend/migrations/002_create_users.sql → paste → Run
   - ... repeat for all 17 files (001 through 017)
   - Open: backend/seeds/demo_data.sql → paste → Run

   OR run them all at once from your computer (after Step 2 below):
   npm run migrate
   npm run seed

---

## PART 2 — BACKEND SETUP (Local) — 5 minutes

Open Command Prompt (cmd.exe) — NOT PowerShell:

   cd "C:\Users\asus\OneDrive\Desktop\BS INFRA\backend"
   npm install

Edit the .env file (already created for you):
   - Open: C:\Users\asus\OneDrive\Desktop\BS INFRA\backend\.env
   - Replace DATABASE_URL with your Neon connection string from Part 1
   - Replace DB_HOST, DB_USER, DB_PASSWORD with your Neon values

Run migrations from your computer:
   npm run migrate
   npm run seed

Test locally:
   npm start
   → Open browser: http://localhost:5000/health
   → Should show: {"status":"OK","version":"5.0.0"}

---

## PART 3 — BACKEND DEPLOY (Railway) — 5 minutes

1. Go to https://railway.app → Sign up with GitHub

2. Click "New Project" → "Deploy from GitHub repo"
   - If you haven't pushed to GitHub yet, do this first:

   In cmd.exe:
   cd "C:\Users\asus\OneDrive\Desktop\BS INFRA\backend"
   git init
   git add .
   git commit -m "BS Infra backend v1"

   Then go to https://github.com/new
   - Create repo named: bs-infra-backend
   - Copy the push commands GitHub shows and run them

3. Back in Railway → select your bs-infra-backend repo → Deploy

4. After deploy starts, click your service → "Variables" tab
   Add these environment variables one by one:

   DATABASE_URL    = (your Neon connection string)
   JWT_SECRET      = bsinfra_super_secret_jwt_key_2026_change_this
   JWT_REFRESH_SECRET = bsinfra_refresh_secret_2026_change_this
   JWT_EXPIRES_IN  = 8h
   NODE_ENV        = production
   PORT            = 5000
   API_PREFIX      = /api
   RATE_LIMIT_WINDOW_MS = 60000
   RATE_LIMIT_MAX_REQUESTS = 100
   LOG_LEVEL       = info

5. Railway will auto-redeploy. Wait ~2 minutes.

6. Click "Settings" → "Networking" → "Generate Domain"
   You'll get a URL like: https://bs-infra-backend-production.up.railway.app

7. Test it:
   Open browser: https://your-railway-url.railway.app/health
   Should show: {"status":"OK"}

   Test login:
   Open browser or Postman:
   POST https://your-railway-url.railway.app/api/auth/login
   Body: {"username":"boss_user","password":"Test@123"}

---

## PART 4 — FRONTEND DEPLOY (Vercel) — 3 minutes

The frontend is a single HTML file. We need to update the API URL in it first.

1. Open: C:\Users\asus\OneDrive\Desktop\BS INFRA\BSInfra_v5.html
   Find this line near the top of the <script> section:
   (The frontend currently uses localStorage — no API calls yet)
   
   For now, deploy as-is. The HTML file works standalone.

2. Go to https://vercel.com → Sign up with GitHub

3. Click "Add New Project" → "Import Git Repository"
   
   First push the frontend to GitHub:
   cd "C:\Users\asus\OneDrive\Desktop\BS INFRA"
   git init
   git add BSInfra_v5.html
   git commit -m "BS Infra frontend v5"
   
   Go to https://github.com/new
   - Create repo: bs-infra-frontend
   - Push to it

4. In Vercel → Import → select bs-infra-frontend
   - Framework Preset: Other
   - Root Directory: ./
   - Click Deploy

5. Vercel gives you: https://bs-infra-frontend.vercel.app

6. Go back to Railway → add this to Variables:
   ALLOWED_ORIGINS = https://bs-infra-frontend.vercel.app

---

## PART 5 — TEST ALL ROLES

Once deployed, test each role at your Railway URL:

   Boss login:
   POST /api/auth/login
   {"username":"boss_user","password":"Test@123"}

   Admin login:
   POST /api/auth/login
   {"username":"admin","password":"Admin@123"}

   All test accounts (password: Test@123):
   boss_user / incharge_user / engineer_user / supervisor_user
   worker_user / driver_user / store_user / supplier_user / client_user

---

## QUICK REFERENCE — API ENDPOINTS

Base URL: https://your-railway-url.railway.app/api

   POST   /auth/login              Login
   GET    /auth/me                 Get current user
   GET    /people                  List people
   POST   /people                  Add person
   GET    /orders                  List orders
   POST   /orders                  Create order
   PATCH  /orders/:id/receive      Receive order
   GET    /store                   Inventory
   POST   /store/opening           Add opening stock
   GET    /store/movements         Movement log
   POST   /dispatches              Dispatch material
   GET    /invoices                List invoices
   POST   /invoices                Create invoice
   GET    /salary                  Salary records
   POST   /salary                  Add salary record
   GET    /expenses                Expenses
   POST   /expenses                Add expense
   GET    /projects                Projects
   POST   /projects                Create project
   GET    /vehicles                Vehicles
   POST   /vehicles                Register vehicle
   POST   /vehicles/logs           Add vehicle log
   GET    /payments                Payment records
   POST   /payments                Add payment
   GET    /subcontractors          Subcontractors
   POST   /subcontractors          Add subcontractor
   POST   /subcontractors/work-orders  Create work order
   POST   /subcontractors/payments     Record payment
   POST   /supervisor-reports      Submit daily report
   POST   /running-bills           Create running bill
   GET    /labour                  Labour register
   POST   /labour                  Add worker
   POST   /labour/attendance       Save attendance
   GET    /labour/muster-roll      Muster roll
   GET    /reconciliation          Material reconciliation
   GET    /checklists/template     Checklist items
   POST   /checklists              Submit checklist
   GET    /dashboard/summary       Boss dashboard
   GET    /dashboard/alerts        Alerts
   GET    /admin/companies         All companies (admin only)
   POST   /admin/users             Create user (admin only)

---

## TROUBLESHOOTING

Problem: npm install fails
Fix: Make sure you're in cmd.exe (not PowerShell)
     cd "C:\Users\asus\OneDrive\Desktop\BS INFRA\backend"
     npm install

Problem: Migration fails with SSL error
Fix: Make sure DATABASE_URL ends with ?sslmode=require

Problem: Railway deploy fails
Fix: Check that Procfile exists with: web: node src/server.js
     Check all env variables are set in Railway dashboard

Problem: CORS error from frontend
Fix: Add your Vercel URL to ALLOWED_ORIGINS in Railway variables

Problem: Login returns 401
Fix: Run seed script first: npm run seed
     Check demo_data.sql was executed on Neon

---

## FILES CREATED

backend/
  src/app.js                    Express app
  src/server.js                 Entry point
  src/config/database.js        DB connection (supports DATABASE_URL)
  src/middleware/auth.js        JWT auth
  src/middleware/roleCheck.js   RBAC
  src/middleware/errorHandler.js Error handling
  src/middleware/validator.js   Input validation
  src/utils/constants.js        Roles, materials, permissions
  src/utils/logger.js           Winston logger
  src/controllers/              18 controller files (all modules)
  src/routes/                   18 route files (all modules)
  migrations/                   17 SQL migration files
  seeds/demo_data.sql           Test data (all 9 roles)
  scripts/migrate.js            Migration runner
  scripts/seed.js               Seed runner
  package.json                  Dependencies
  .env                          Config (fill with your values)
  .env.example                  Template
  .gitignore                    Git ignore
  Procfile                      Railway start command

---

Total time to deploy: ~15 minutes
