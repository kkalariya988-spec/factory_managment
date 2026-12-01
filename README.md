# Factory Management System

A comprehensive industrial plant monitoring and factory management web application built on ASP.NET.

## Architecture & Diagrams
- **Class Diagram & Domain Architecture**: See [CLASS_DIAGRAM.md](CLASS_DIAGRAM.md) for full UML class diagrams, domain entities, web page controllers, and data dictionary.

## Database Setup (Visual Studio LocalDB)
The project includes a ready-to-run database creation & seeding script: [Database_Setup.sql](Database_Setup.sql).

### How to run in Visual Studio:
1. Open Visual Studio with this project.
2. Go to **View** -> **SQL Server Object Explorer** (or **Server Explorer**).
3. Expand **SQL Server** -> **(localdb)\MSSQLLocalDB**.
4. Right-click on **(localdb)\MSSQLLocalDB** (or Databases) and click **New Query...**.
5. Open and paste the contents of Database_Setup.sql and click **Execute (Ctrl + Shift + E)**.
6. The FactoryManagementDB database with all tables, constraints, foreign keys, and seed data will be created.
