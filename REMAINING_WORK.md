# Remaining Work & Implementation Plan

This document tracks all remaining backend, database, and integration work for the **Factory Management** ASP.NET WebForms application, along with how each part should be implemented. Mark items with `[x]` as they are completed.

---

## 1. Database Setup & Data Access Layer
**How it gets done:**
- Configure the SQL Server connection string in `Web.config` under `<connectionStrings>`.
- Run `Database_Setup.sql` against SQL Server to create all required tables, keys, and seed data.
- Create a shared database helper class (e.g., `App_Code/DbHelper.cs` or `Data/DbHelper.cs`) using `System.Data.SqlClient` (`SqlConnection`, `SqlCommand`, `SqlDataAdapter`) with parameterized queries to prevent SQL injection.

**Checklist:**
- [x] Configure SQL Server connection string in `Web.config`
- [x] Execute `Database_Setup.sql` and verify all tables
- [x] Create shared `DbHelper` class for parameterized SQL queries

---

## 2. Authentication & Forgot Password (OTP)
**How it gets done:**
- **Login (`Auth/Login.aspx.cs`)**: Query the Users table by email/username, verify the hashed password (e.g., PBKDF2 / BCrypt), and issue `FormsAuthentication.RedirectFromLoginPage` only on valid credentials.
- **Registration (`Auth/CreateAccount.aspx.cs`)**: Validate inputs, check for duplicate email, hash the password, and insert the new user into the database.
- **Forgot Password + OTP (`Auth/ForgotPassword.aspx.cs`, `Auth/OtpVerification.aspx.cs`, `Auth/ResetPassword.aspx.cs`)**:
  - Generate a random 6-digit OTP, store it in the database (or `Session` with an expiration timestamp), and send it via SMTP (`System.Net.Mail.SmtpClient`).
  - In `OtpVerification.aspx.cs`, validate the entered OTP and check expiration before redirecting to `ResetPassword.aspx`.
  - In `ResetPassword.aspx.cs`, hash the new password and update the user's record.
- **Logout (`Auth/Logout.aspx.cs`)**: Call `FormsAuthentication.SignOut()` and clear session state.

**Checklist:**
- [x] Implement real password hashing & login verification in `Auth/Login.aspx.cs`
- [x] Implement user registration in `Auth/CreateAccount.aspx.cs`
- [x] Implement OTP generation & email sending in `Auth/ForgotPassword.aspx.cs`
- [x] Implement OTP validation & expiry check in `Auth/OtpVerification.aspx.cs`
- [x] Implement password update in `Auth/ResetPassword.aspx.cs`
- [x] Verify session/cookie cleanup in `Auth/Logout.aspx.cs`

---

## 3. User Management & Profile
**How it gets done:**
- **User Management (`UserManagement/Default.aspx.cs`)**: Bind user list from the database, support role assignment, activate/deactivate users, and enforce admin-only access.
- **Profile (`Profile/Default.aspx` + code-behind)**: Load logged-in user details, allow updating profile info, changing password, and saving notification preferences to the database.

**Checklist:**
- [x] Wire `UserManagement/Default.aspx.cs` to database (list, add, edit, role, status)
- [x] Add `Profile/Default.aspx.cs` to load/save user profile, password change, and preferences

---

## 4. Core Factory Modules (CRUD & Business Logic)
**How it gets done:**
Replace static/dummy UI data in each module's `.aspx.cs` code-behind with database queries (`SELECT`, `INSERT`, `UPDATE`, `DELETE`) and bind results to GridViews/Repeaters/Charts.

### Dashboard (`Default.aspx.cs`)
- [x] Load live KPIs (active machines, production counts, low-stock alerts, recent orders)

### CNC Planning (`CNCPlanning/Default.aspx.cs`)
- [x] Load, create, update, and schedule CNC jobs in the database

### Machines & Operations (`Machines/`)
- [ ] `Machines/Default.aspx.cs` — List machines and live status
- [ ] `Machines/AddMachine.aspx.cs` — Insert new machine records
- [ ] `Machines/ProductionMonitoring.aspx.cs` — Track real-time/logged machine output
- [ ] `Machines/QualityInspection.aspx.cs` — Record pass/fail inspection results
- [ ] `Machines/FinishedGoods.aspx.cs` — Track completed goods inventory
- [ ] `Machines/DispatchTracking.aspx.cs` — Manage shipment & dispatch records

### Materials & Inventory (`Materials/`)
- [ ] `Materials/Default.aspx.cs` — Materials overview
- [ ] `Materials/Add.aspx.cs` — Add new raw materials
- [ ] `Materials/Inventory.aspx.cs` — Stock levels & low-stock thresholds
- [ ] `Materials/PurchaseOrder.aspx.cs` — Create and track purchase orders
- [ ] `Materials/SupplierManagement.aspx.cs` — Manage supplier directory

### Production (`Production/Default.aspx.cs`)
- [ ] Manage production batches, targets, and completion status

### Alerts & Reports (`Alerts/`, `ReportsAnalytics/`)
- [ ] Wire `Alerts/` to trigger/display real system alerts (low stock, machine downtime, QA failures)
- [ ] Wire `ReportsAnalytics/` to aggregate real database metrics for reports and charts

---

## 5. Testing & Final Verification
**How it gets done:**
- Test every form for validation, error handling, and SQL/XSS safety.
- Verify role-based access control so unauthorized users cannot access restricted pages.
- Run end-to-end flows: Register -> Login -> Forgot Password (OTP) -> Reset Password -> CRUD operations across modules.

**Checklist:**
- [ ] End-to-end auth & Forgot Password OTP flow tested
- [ ] All module CRUD operations tested against SQL Server
- [ ] Role-based authorization & error handling verified
