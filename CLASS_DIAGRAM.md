# Factory Management System - Class Diagram & Architecture Design

This document details the comprehensive Unified Modeling Language (UML) Class Diagram for the **Factory Management System**, capturing domain models, core business relationships, data structures, and the ASP.NET architecture.

---

## 1. Domain Class Diagram (Entities & Business Logic)

```mermaid
classDiagram
    direction TB

    %% Enums
    class UserRole {
        <<enumeration>>
        Admin
        PlantManager
        Operator
        QualityInspector
        InventoryManager
    }

    class MachineStatus {
        <<enumeration>>
        Online
        Maintenance
        Stopped
        Offline
    }

    class ProductionStatus {
        <<enumeration>>
        Scheduled
        InProgress
        OnHold
        Completed
        Cancelled
    }

    class MaterialCategory {
        <<enumeration>>
        RawMaterial
        FinishedGoods
        SpareParts
        Consumables
    }

    class InspectionResult {
        <<enumeration>>
        Passed
        Rework
        Rejected
    }

    class AlertSeverity {
        <<enumeration>>
        Info
        Warning
        Critical
    }

    class DispatchStatus {
        <<enumeration>>
        Pending
        InTransit
        Delivered
        Returned
    }

    %% User & Authentication
    class User {
        +int UserId
        +string EmployeeId
        +string FullName
        +string Email
        +string PhoneNumber
        +string PasswordHash
        +UserRole Role
        +bool IsActive
        +DateTime CreatedAt
        +DateTime? LastLoginAt
        +bool VerifyCredentials(string password)
        +void UpdateProfile(string name, string phone)
        +void ChangePassword(string newHash)
    }

    %% Machine Management
    class Machine {
        +string MachineId
        +string MachineName
        +string Model
        +string MachineType
        +string Brand
        +string ProductionLine
        +string Area
        +MachineStatus Status
        +decimal UtilizationRate
        +DateTime PurchaseDate
        +string Notes
        +void UpdateStatus(MachineStatus newStatus)
        +void RecordUtilization(decimal rate)
    }

    %% Materials & Suppliers
    class Supplier {
        +int SupplierId
        +string SupplierName
        +string ContactPerson
        +string Email
        +string Phone
        +string Address
        +string Rating
        +void AddPurchaseOrder(PurchaseOrder order)
    }

    class Material {
        +int MaterialId
        +string ItemCode
        +string MaterialName
        +MaterialCategory Category
        +int CurrentStock
        +int MinimumStockLevel
        +int ReorderLevel
        +string UnitOfMeasure
        +decimal UnitPrice
        +bool IsLowStock()
        +void AdjustStock(int quantityDelta)
    }

    class PurchaseOrder {
        +string OrderNumber
        +int SupplierId
        +DateTime OrderDate
        +DateTime ExpectedDeliveryDate
        +string Status
        +decimal TotalAmount
        +void Approve()
        +void MarkReceived()
    }

    class PurchaseOrderItem {
        +int ItemId
        +string OrderNumber
        +int MaterialId
        +int Quantity
        +decimal UnitPrice
        +decimal SubTotal
    }

    %% CNC Planning & Production
    class CNCPlan {
        +string PlanId
        +string PartJobName
        +string MachineId
        +int MaterialId
        +int Quantity
        +DateTime StartDate
        +DateTime DueDate
        +string Status
        +int ProgressPercentage
        +void SchedulePlan()
        +void UpdateProgress(int progress)
    }

    class ProductionOrder {
        +string OrderNumber
        +string ItemProductName
        +string Department
        +string MachineId
        +int PlannedQuantity
        +int ProducedQuantity
        +ProductionStatus Status
        +int ProgressPercentage
        +DateTime DueDate
        +void StartProduction()
        +void CompleteProduction()
        +void PutOnHold(string reason)
    }

    %% Quality & Finished Goods
    class QualityInspection {
        +string InspectionId
        +string ProductionOrderNumber
        +string InspectorId
        +DateTime InspectionDate
        +int SampleSize
        +int PassedCount
        +int DefectCount
        +InspectionResult Result
        +string Remarks
        +void ValidateQuality()
    }

    class FinishedGood {
        +string SkuCode
        +string ProductName
        +string BatchNumber
        +int QuantityInStock
        +string WarehouseLocation
        +DateTime ManufacturingDate
        +void AllocateForDispatch(int qty)
    }

    class DispatchRecord {
        +string DispatchId
        +string SkuCode
        +string CustomerName
        +string Destination
        +int DispatchedQuantity
        +DateTime DispatchDate
        +DispatchStatus Status
        +string TrackingNumber
        +void UpdateDeliveryStatus(DispatchStatus newStatus)
    }

    %% System Monitoring & Alerts
    class SystemAlert {
        +int AlertId
        +string Title
        +string Message
        +AlertSeverity Severity
        +string SourceModule
        +DateTime Timestamp
        +bool IsAcknowledged
        +void Acknowledge(string acknowledgedBy)
    }

    %% Relationships & Multiplicity
    User "1" --> "*" SystemAlert : acknowledges
    Machine "1" --> "*" CNCPlan : assigned_to
    Machine "1" --> "*" ProductionOrder : processes
    Material "1" --> "*" CNCPlan : required_by
    Material "1" --> "*" PurchaseOrderItem : contained_in
    Supplier "1" --> "*" PurchaseOrder : supplies
    PurchaseOrder "1" *-- "*" PurchaseOrderItem : contains
    ProductionOrder "1" --> "*" QualityInspection : inspected_by
    ProductionOrder "1" ..> FinishedGood : outputs
    FinishedGood "1" --> "*" DispatchRecord : dispatched_via
    User "*" --> "1" UserRole : has_role
    Machine "*" --> "1" MachineStatus : has_status
    ProductionOrder "*" --> "1" ProductionStatus : has_status
    QualityInspection "*" --> "1" InspectionResult : evaluation
    SystemAlert "*" --> "1" AlertSeverity : classified_as
    DispatchRecord "*" --> "1" DispatchStatus : current_status
```

---

## 2. Web Presentation & Application Layer Class Diagram

```mermaid
classDiagram
    direction TB

    class MasterPage {
        <<System.Web.UI>>
    }

    class Page {
        <<System.Web.UI>>
    }

    class SiteMaster {
        +HtmlForm form1
        +ContentPlaceHolder MainContent
        #void Page_Load(object sender, EventArgs e)
    }

    class Site_Mobile {
        +ContentPlaceHolder MainContent
        #void Page_Load(object sender, EventArgs e)
    }

    class DefaultDashboard {
        <<Page>>
        #void Page_Load(object sender, EventArgs e)
    }

    class ProductionDefault {
        <<Page>>
        #void Page_Load(object sender, EventArgs e)
    }

    class CNCPlanningDefault {
        <<Page>>
        #void Page_Load(object sender, EventArgs e)
    }

    class MachinesDefault {
        <<Page>>
        #void Page_Load(object sender, EventArgs e)
    }

    class AddMachinePage {
        <<Page>>
        #void Page_Load(object sender, EventArgs e)
    }

    class MaterialsDefault {
        <<Page>>
        #void Page_Load(object sender, EventArgs e)
    }

    class QualityInspectionPage {
        <<Page>>
        #void Page_Load(object sender, EventArgs e)
    }

    class DispatchTrackingPage {
        <<Page>>
        #void Page_Load(object sender, EventArgs e)
    }

    class UserManagementDefault {
        <<Page>>
        #void Page_Load(object sender, EventArgs e)
    }

    class Login {
        <<Page>>
        +TextBox txtEmail
        +TextBox txtPassword
        +Button btnLogin
        #void Page_Load(object sender, EventArgs e)
        #void btnLogin_Click(object sender, EventArgs e)
    }

    class CreateAccount {
        <<Page>>
        +TextBox txtFullName
        +TextBox txtEmail
        +TextBox txtPassword
        +Button btnRegister
        #void Page_Load(object sender, EventArgs e)
        #void btnRegister_Click(object sender, EventArgs e)
    }

    %% Inheritance
    MasterPage <|-- SiteMaster
    MasterPage <|-- Site_Mobile
    Page <|-- DefaultDashboard
    Page <|-- ProductionDefault
    Page <|-- CNCPlanningDefault
    Page <|-- MachinesDefault
    Page <|-- AddMachinePage
    Page <|-- MaterialsDefault
    Page <|-- QualityInspectionPage
    Page <|-- DispatchTrackingPage
    Page <|-- UserManagementDefault
    Page <|-- Login
    Page <|-- CreateAccount

    %% Association
    SiteMaster o-- Page : hosts_content
```

---

## 3. Class Specifications & Data Dictionary

| Class Name | Module | Description & Responsibilities | Key Attributes & Methods |
|---|---|---|---|
| **User** | Authentication & RBAC | Manages credentials, roles, and profiles for operators, managers, and admins. | `EmployeeId`, `Email`, `Role`, `VerifyCredentials()`, `UpdateProfile()` |
| **Machine** | Machine Management | Real-time tracking of plant machines, type, line location, status, and utilization. | `MachineId`, `Status`, `UtilizationRate`, `UpdateStatus()` |
| **Material** | Inventory Management | Tracks raw materials, consumables, minimum stock thresholds, and stock replenishment. | `ItemCode`, `CurrentStock`, `ReorderLevel`, `IsLowStock()` |
| **Supplier** | Procurement | Maintains external vendor information, rating, and purchase orders. | `SupplierId`, `ContactPerson`, `AddPurchaseOrder()` |
| **PurchaseOrder** | Procurement | Procurement orders for restocking materials with supplier details and receipt status. | `OrderNumber`, `ExpectedDeliveryDate`, `Approve()`, `MarkReceived()` |
| **CNCPlan** | CNC Machining | Schedules CNC jobs, assigned machines, material consumption, and timelines. | `PlanId`, `PartJobName`, `StartDate`, `DueDate`, `UpdateProgress()` |
| **ProductionOrder** | Production Monitoring | Controls factory production batches, planned vs actual quantities, and progress. | `OrderNumber`, `PlannedQuantity`, `ProducedQuantity`, `StartProduction()` |
| **QualityInspection**| Quality Assurance | Inspects finished/in-progress batches against defects, passing or rejecting items. | `InspectionId`, `SampleSize`, `DefectCount`, `Result`, `ValidateQuality()` |
| **FinishedGood** | Warehousing | Storage and inventory tracking of inspected products ready for distribution. | `SkuCode`, `BatchNumber`, `QuantityInStock`, `AllocateForDispatch()` |
| **DispatchRecord** | Logistics | Tracks outgoing shipments, customer destinations, delivery tracking numbers, and progress. | `DispatchId`, `TrackingNumber`, `Status`, `UpdateDeliveryStatus()` |
| **SystemAlert** | Notifications | Real-time critical errors, machine stoppage alerts, and low stock warnings. | `AlertId`, `Severity`, `SourceModule`, `Acknowledge()` |
