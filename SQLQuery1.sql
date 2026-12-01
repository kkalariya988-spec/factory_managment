-- ==============================================================================
-- Factory Management System - Database Creation & Setup Script
-- Compatible with: Microsoft SQL Server / LocalDB (Visual Studio Server Explorer / SQL Server Object Explorer)
-- ==============================================================================

-- 1. Create Database (If creating as a standalone database in LocalDB instance)
-- In Visual Studio: You can connect to (localdb)\MSSQLLocalDB and run this script, 
-- or create a Service-based Database (FactoryManagementDB.mdf) in App_Data and execute the tables creation script.

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'FactoryManagementDB')
BEGIN
    CREATE DATABASE [FactoryManagementDB];
END
GO

USE [FactoryManagementDB];
GO

-- ==============================================================================
-- 2. Drop Foreign Keys & Tables in reverse order if they exist
-- ==============================================================================
IF OBJECT_ID('dbo.SystemAlerts', 'U') IS NOT NULL DROP TABLE dbo.SystemAlerts;
IF OBJECT_ID('dbo.DispatchRecords', 'U') IS NOT NULL DROP TABLE dbo.DispatchRecords;
IF OBJECT_ID('dbo.FinishedGoods', 'U') IS NOT NULL DROP TABLE dbo.FinishedGoods;
IF OBJECT_ID('dbo.QualityInspections', 'U') IS NOT NULL DROP TABLE dbo.QualityInspections;
IF OBJECT_ID('dbo.ProductionOrders', 'U') IS NOT NULL DROP TABLE dbo.ProductionOrders;
IF OBJECT_ID('dbo.CNCPlans', 'U') IS NOT NULL DROP TABLE dbo.CNCPlans;
IF OBJECT_ID('dbo.PurchaseOrderItems', 'U') IS NOT NULL DROP TABLE dbo.PurchaseOrderItems;
IF OBJECT_ID('dbo.PurchaseOrders', 'U') IS NOT NULL DROP TABLE dbo.PurchaseOrders;
IF OBJECT_ID('dbo.Materials', 'U') IS NOT NULL DROP TABLE dbo.Materials;
IF OBJECT_ID('dbo.Suppliers', 'U') IS NOT NULL DROP TABLE dbo.Suppliers;
IF OBJECT_ID('dbo.Machines', 'U') IS NOT NULL DROP TABLE dbo.Machines;
IF OBJECT_ID('dbo.Users', 'U') IS NOT NULL DROP TABLE dbo.Users;
GO

-- ==============================================================================
-- 3. Users & Authentication
-- ==============================================================================
CREATE TABLE dbo.Users (
    UserId INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeId NVARCHAR(50) NOT NULL UNIQUE,
    FullName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(120) NOT NULL UNIQUE,
    PhoneNumber NVARCHAR(20) NULL,
    PasswordHash NVARCHAR(255) NOT NULL,
    Role NVARCHAR(50) NOT NULL DEFAULT 'Operator', -- Admin, PlantManager, Operator, QualityInspector, InventoryManager
    IsActive BIT NOT NULL DEFAULT 1,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETDATE(),
    LastLoginAt DATETIME2 NULL
);
GO

-- ==============================================================================
-- 4. Machines
-- ==============================================================================
CREATE TABLE dbo.Machines (
    MachineId NVARCHAR(50) PRIMARY KEY, -- e.g. CNC-01, M-101
    MachineName NVARCHAR(100) NOT NULL,
    Model NVARCHAR(100) NULL,
    MachineType NVARCHAR(50) NOT NULL, -- CNC, Milling, Lathe, Robotics, Casting
    Brand NVARCHAR(100) NULL,
    ProductionLine NVARCHAR(50) NOT NULL, -- Line A, Line B, CNC Unit
    Area NVARCHAR(100) NULL,
    Status NVARCHAR(50) NOT NULL DEFAULT 'Online', -- Online, Maintenance, Stopped, Offline
    UtilizationRate DECIMAL(5,2) NOT NULL DEFAULT 0.00,
    PurchaseDate DATE NULL,
    Notes NVARCHAR(500) NULL,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETDATE()
);
GO

-- ==============================================================================
-- 5. Suppliers & Materials (Inventory)
-- ==============================================================================
CREATE TABLE dbo.Suppliers (
    SupplierId INT IDENTITY(1,1) PRIMARY KEY,
    SupplierName NVARCHAR(150) NOT NULL,
    ContactPerson NVARCHAR(100) NULL,
    Email NVARCHAR(120) NULL,
    Phone NVARCHAR(25) NULL,
    Address NVARCHAR(255) NULL,
    Rating DECIMAL(3,2) DEFAULT 5.0,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETDATE()
);
GO

CREATE TABLE dbo.Materials (
    MaterialId INT IDENTITY(1,1) PRIMARY KEY,
    ItemCode NVARCHAR(50) NOT NULL UNIQUE, -- e.g. MAT-101, AL-6061
    MaterialName NVARCHAR(120) NOT NULL,
    Category NVARCHAR(50) NOT NULL, -- Raw Material, Finished Goods, Spare Parts, Consumables
    CurrentStock INT NOT NULL DEFAULT 0,
    MinimumStockLevel INT NOT NULL DEFAULT 10,
    ReorderLevel INT NOT NULL DEFAULT 25,
    UnitOfMeasure NVARCHAR(20) NOT NULL DEFAULT 'Nos', -- Nos, Kg, Meters, Liters
    UnitPrice DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETDATE()
);
GO

CREATE TABLE dbo.PurchaseOrders (
    OrderNumber NVARCHAR(50) PRIMARY KEY, -- e.g. PO-1234
    SupplierId INT NOT NULL,
    OrderDate DATETIME2 NOT NULL DEFAULT GETDATE(),
    ExpectedDeliveryDate DATETIME2 NULL,
    Status NVARCHAR(50) NOT NULL DEFAULT 'Pending', -- Pending, Approved, Shipped, Received, Cancelled
    TotalAmount DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT FK_PurchaseOrders_Supplier FOREIGN KEY (SupplierId) REFERENCES dbo.Suppliers(SupplierId) ON DELETE CASCADE
);
GO

CREATE TABLE dbo.PurchaseOrderItems (
    ItemId INT IDENTITY(1,1) PRIMARY KEY,
    OrderNumber NVARCHAR(50) NOT NULL,
    MaterialId INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(18,2) NOT NULL,
    SubTotal AS (Quantity * UnitPrice),
    CONSTRAINT FK_POItems_Order FOREIGN KEY (OrderNumber) REFERENCES dbo.PurchaseOrders(OrderNumber) ON DELETE CASCADE,
    CONSTRAINT FK_POItems_Material FOREIGN KEY (MaterialId) REFERENCES dbo.Materials(MaterialId)
);
GO

-- ==============================================================================
-- 6. CNC Planning
-- ==============================================================================
CREATE TABLE dbo.CNCPlans (
    PlanId NVARCHAR(50) PRIMARY KEY, -- e.g. PLAN-2401
    PartJobName NVARCHAR(120) NOT NULL,
    MachineId NVARCHAR(50) NOT NULL,
    MaterialId INT NULL,
    Quantity INT NOT NULL DEFAULT 1,
    StartDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    Status NVARCHAR(50) NOT NULL DEFAULT 'Not Started', -- Not Started, In Progress, Completed, Pending
    ProgressPercentage INT NOT NULL DEFAULT 0,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_CNCPlans_Machine FOREIGN KEY (MachineId) REFERENCES dbo.Machines(MachineId),
    CONSTRAINT FK_CNCPlans_Material FOREIGN KEY (MaterialId) REFERENCES dbo.Materials(MaterialId)
);
GO

-- ==============================================================================
-- 7. Production Orders
-- ==============================================================================
CREATE TABLE dbo.ProductionOrders (
    OrderNumber NVARCHAR(50) PRIMARY KEY, -- e.g. PROD-024
    ItemProductName NVARCHAR(150) NOT NULL,
    Department NVARCHAR(100) NOT NULL, -- CNC Machining, Casting, Assembly
    MachineId NVARCHAR(50) NULL,
    PlannedQuantity INT NOT NULL,
    ProducedQuantity INT NOT NULL DEFAULT 0,
    Status NVARCHAR(50) NOT NULL DEFAULT 'Scheduled', -- Scheduled, In Progress, On Hold, Completed, Cancelled
    ProgressPercentage INT NOT NULL DEFAULT 0,
    DueDate DATE NULL,
    CreatedAt DATETIME2 NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_ProductionOrders_Machine FOREIGN KEY (MachineId) REFERENCES dbo.Machines(MachineId)
);
GO

-- ==============================================================================
-- 8. Quality Inspection
-- ==============================================================================
CREATE TABLE dbo.QualityInspections (
    InspectionId NVARCHAR(50) PRIMARY KEY, -- e.g. QC-901
    ProductionOrderNumber NVARCHAR(50) NOT NULL,
    InspectorId INT NULL,
    InspectionDate DATETIME2 NOT NULL DEFAULT GETDATE(),
    SampleSize INT NOT NULL,
    PassedCount INT NOT NULL DEFAULT 0,
    DefectCount INT NOT NULL DEFAULT 0,
    Result NVARCHAR(50) NOT NULL DEFAULT 'Passed', -- Passed, Rework, Rejected
    Remarks NVARCHAR(500) NULL,
    CONSTRAINT FK_Quality_ProductionOrder FOREIGN KEY (ProductionOrderNumber) REFERENCES dbo.ProductionOrders(OrderNumber),
    CONSTRAINT FK_Quality_Inspector FOREIGN KEY (InspectorId) REFERENCES dbo.Users(UserId)
);
GO

-- ==============================================================================
-- 9. Finished Goods & Dispatch Tracking
-- ==============================================================================
CREATE TABLE dbo.FinishedGoods (
    SkuCode NVARCHAR(50) PRIMARY KEY, -- e.g. FG-8801
    ProductName NVARCHAR(150) NOT NULL,
    BatchNumber NVARCHAR(50) NOT NULL,
    QuantityInStock INT NOT NULL DEFAULT 0,
    WarehouseLocation NVARCHAR(100) NULL,
    ManufacturingDate DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    CreatedAt DATETIME2 NOT NULL DEFAULT GETDATE()
);
GO

CREATE TABLE dbo.DispatchRecords (
    DispatchId NVARCHAR(50) PRIMARY KEY, -- e.g. DSP-501
    SkuCode NVARCHAR(50) NOT NULL,
    CustomerName NVARCHAR(150) NOT NULL,
    Destination NVARCHAR(200) NOT NULL,
    DispatchedQuantity INT NOT NULL,
    DispatchDate DATETIME2 NOT NULL DEFAULT GETDATE(),
    Status NVARCHAR(50) NOT NULL DEFAULT 'In Transit', -- Pending, In Transit, Delivered, Returned
    TrackingNumber NVARCHAR(100) NULL,
    CONSTRAINT FK_Dispatch_FinishedGood FOREIGN KEY (SkuCode) REFERENCES dbo.FinishedGoods(SkuCode)
);
GO

-- ==============================================================================
-- 10. System Alerts
-- ==============================================================================
CREATE TABLE dbo.SystemAlerts (
    AlertId INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(150) NOT NULL,
    Message NVARCHAR(500) NOT NULL,
    Severity NVARCHAR(50) NOT NULL DEFAULT 'Warning', -- Info, Warning, Critical
    SourceModule NVARCHAR(50) NOT NULL, -- Machine, Inventory, Production, Quality
    Timestamp DATETIME2 NOT NULL DEFAULT GETDATE(),
    IsAcknowledged BIT NOT NULL DEFAULT 0,
    AcknowledgedBy INT NULL,
    AcknowledgedAt DATETIME2 NULL,
    CONSTRAINT FK_Alerts_AcknowledgedBy FOREIGN KEY (AcknowledgedBy) REFERENCES dbo.Users(UserId)
);
GO

-- ==============================================================================
-- 11. Initial Seed Data (Matches the UI Mockups & Class Diagram)
-- ==============================================================================

-- Users
INSERT INTO dbo.Users (EmployeeId, FullName, Email, PhoneNumber, PasswordHash, Role)
VALUES 
('EMP-001', 'Admin', 'admin@factorymonitoring.com', '+1 555-0199', 'admin123', 'Admin'),
('EMP-002', 'Sarah Jenkins', 'sarah.j@factorymonitoring.com', '+1 555-0144', 'user123', 'PlantManager'),
('EMP-003', 'John Doe', 'john.doe@factorymonitoring.com', '+1 555-0177', 'user123', 'Operator');

-- Machines
INSERT INTO dbo.Machines (MachineId, MachineName, Model, MachineType, Brand, ProductionLine, Area, Status, UtilizationRate, PurchaseDate)
VALUES
('CNC-01', 'CNC Lathe 1', 'VX-400', 'CNC', 'Haas', 'Line A', 'Bay 1', 'Online', 85.00, '2023-01-15'),
('CNC-02', 'CNC Milling A', 'VF-2', 'CNC', 'Haas', 'Line A', 'Bay 2', 'Online', 78.00, '2023-03-20'),
('CNC-03', '5-Axis CNC Center', 'UMC-750', 'CNC', 'Haas', 'Line B', 'Bay 1', 'Online', 92.00, '2023-06-10'),
('M-102', 'Milling Machine A', 'MM-200', 'Milling', 'Bridgeport', 'Line B', 'Bay 3', 'Maintenance', 0.00, '2022-11-05'),
('M-103', 'Assembly Robot 3', 'IRB-2600', 'Robotics', 'ABB', 'Line A', 'Bay 4', 'Stopped', 0.00, '2024-01-12'),
('CAST-01', 'Casting Press Unit', 'CP-500', 'Casting', 'Buhler', 'Casting Line', 'Shop Floor 2', 'Online', 65.00, '2021-08-30');

-- Suppliers
INSERT INTO dbo.Suppliers (SupplierName, ContactPerson, Email, Phone, Address, Rating)
VALUES
('Apex Metal Works', 'Robert Green', 'orders@apexmetals.com', '+1 800-555-1100', 'Industrial Area, Sector 5', 4.8),
('Precision Tools Ltd.', 'Clara Vance', 'sales@precisiontools.com', '+1 800-555-2200', 'Highland Park, Bldg 4', 4.9);

-- Materials
INSERT INTO dbo.Materials (ItemCode, MaterialName, Category, CurrentStock, MinimumStockLevel, ReorderLevel, UnitOfMeasure, UnitPrice)
VALUES
('AL-6061', 'Aluminum 6061 Bar', 'Raw Material', 450, 100, 200, 'Nos', 45.50),
('ST-1045', 'Steel 1045 Rod', 'Raw Material', 320, 80, 150, 'Nos', 62.00),
('CI-200', 'Cast Iron Block', 'Raw Material', 180, 50, 100, 'Nos', 88.00),
('BR-01', 'Brass Bushing Stock', 'Raw Material', 15, 20, 40, 'Nos', 35.00);

-- CNC Plans
INSERT INTO dbo.CNCPlans (PlanId, PartJobName, MachineId, MaterialId, Quantity, StartDate, DueDate, Status, ProgressPercentage)
VALUES
('PLAN-2401', 'Gear Housing', 'CNC-01', 1, 50, '2026-05-25', '2026-05-28', 'Completed', 100),
('PLAN-2402', 'Shaft Holder', 'CNC-02', 2, 30, '2026-05-26', '2026-05-30', 'In Progress', 60),
('PLAN-2403', 'Valve Block', 'CNC-03', 3, 20, '2026-05-27', '2026-05-31', 'In Progress', 40),
('PLAN-2404', 'Motor Bracket', 'CNC-01', 1, 40, '2026-05-28', '2026-06-02', 'Pending', 0),
('PLAN-2405', 'End Plate', 'CNC-02', 2, 25, '2026-05-29', '2026-06-03', 'Not Started', 0);

-- Production Orders
INSERT INTO dbo.ProductionOrders (OrderNumber, ItemProductName, Department, MachineId, PlannedQuantity, ProducedQuantity, Status, ProgressPercentage, DueDate)
VALUES
('PROD-024', 'Gear Shaft', 'CNC Machining', 'CNC-02', 200, 170, 'In Progress', 85, '2025-05-29'),
('PROD-025', 'Bearing Housing', 'CNC Machining', 'CNC-01', 150, 90, 'In Progress', 60, '2025-05-30'),
('PROD-026', 'Valve Body', 'Casting', 'CAST-01', 250, 50, 'On Hold', 20, '2025-05-31'),
('PROD-027', 'Piston Rod', 'CNC Machining', 'CNC-03', 120, 120, 'Completed', 100, '2025-05-28');

-- Quality Inspection
INSERT INTO dbo.QualityInspections (InspectionId, ProductionOrderNumber, InspectorId, SampleSize, PassedCount, DefectCount, Result, Remarks)
VALUES
('QC-901', 'PROD-024', 1, 20, 19, 1, 'Passed', 'Minor dimensional variance on 1 piece, within tolerance'),
('QC-902', 'PROD-027', 1, 25, 25, 0, 'Passed', 'All units met quality standard specifications');

-- Finished Goods
INSERT INTO dbo.FinishedGoods (SkuCode, ProductName, BatchNumber, QuantityInStock, WarehouseLocation)
VALUES
('FG-1001', 'Gear Shaft Assembled', 'B-4321', 120, 'Warehouse A - Rack 3'),
('FG-1002', 'Piston Rod Assembly', 'B-4322', 95, 'Warehouse A - Rack 4');

-- Dispatch Records
INSERT INTO dbo.DispatchRecords (DispatchId, SkuCode, CustomerName, Destination, DispatchedQuantity, Status, TrackingNumber)
VALUES
('DSP-501', 'FG-1001', 'Apex Automotive', 'Detroit, MI', 60, 'In Transit', 'TRK-983421'),
('DSP-502', 'FG-1002', 'Global Turbines Inc.', 'Houston, TX', 40, 'Delivered', 'TRK-983110');

-- System Alerts
INSERT INTO dbo.SystemAlerts (Title, Message, Severity, SourceModule, IsAcknowledged)
VALUES
('Low Stock Warning', 'Brass Bushing Stock (BR-01) is below reorder level (15 Nos remaining).', 'Warning', 'Inventory', 0),
('Machine Offline', 'Assembly Robot 3 (M-103) reported unexpected stoppage.', 'Critical', 'Machine', 0),
('Production Completed', 'Order PROD-027 (Piston Rod) 100% finished on CNC-03.', 'Info', 'Production', 1);

GO

PRINT 'FactoryManagementDB created and seeded successfully!';
