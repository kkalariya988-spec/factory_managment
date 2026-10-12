<%@ Page Title="Add Report" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div class="d-flex align-items-center gap-3">
            <a href="~/ReportsAnalytics" runat="server" class="btn btn-light bg-white border shadow-sm rounded-circle p-2 text-dark d-flex align-items-center justify-content-center" style="width: 40px; height: 40px;">
                <i class="bi bi-chevron-left fs-5"></i>
            </a>
            <div>
                <h4 class="mb-0 fw-bold">Add Report</h4>
                <div class="text-muted" style="font-size: 0.85rem;">Create a new report for analysis and tracking</div>
            </div>
        </div>
        <div class="d-flex align-items-center gap-3">
            <div class="input-group" style="width: 250px;">
                <input type="text" class="form-control bg-white" placeholder="Search here....." aria-label="Search" style="border-radius: 20px 0 0 20px; border-right: none;" />
                <span class="input-group-text bg-white" style="border-radius: 0 20px 20px 0; border-left: none;">
                    <i class="bi bi-search text-muted"></i>
                </span>
            </div>
            <div class="d-flex align-items-center bg-white px-3 py-2 rounded-pill shadow-sm">
                <div class="bg-primary bg-opacity-10 text-primary rounded-circle d-flex justify-content-center align-items-center me-2" style="width: 30px; height: 30px;">
                    <i class="bi bi-person-fill"></i>
                </div>
                <span class="fw-semibold" style="font-size: 0.9rem;">Admin <i class="bi bi-chevron-down ms-1" style="font-size: 0.7rem;"></i></span>
            </div>
        </div>
    </div>

    <!-- Main Add Report Form Container -->
    <div class="d-flex flex-column gap-4 mb-4">
        <!-- Section 1: Report Information -->
        <div class="card border-0 shadow-sm rounded-4 p-4">
            <div class="d-flex align-items-center gap-2 mb-3">
                <i class="bi bi-card-text text-primary fs-5"></i>
                <h6 class="fw-bold mb-0">Report Information</h6>
            </div>
            <div class="row g-3">
                <div class="col-md-4">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">Report Name</label>
                    <input type="text" class="form-control" placeholder="Enter report name" style="font-size: 0.85rem;" />
                </div>
                <div class="col-md-4">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">Report Type</label>
                    <select class="form-select" style="font-size: 0.85rem;">
                        <option selected disabled>Select report type</option>
                        <option>Production Report</option>
                        <option>Machine Utilization Report</option>
                        <option>Inventory Summary Report</option>
                        <option>Quality Report</option>
                        <option>Downtime Report</option>
                    </select>
                </div>
                <div class="col-md-4">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">Category</label>
                    <select class="form-select" style="font-size: 0.85rem;">
                        <option selected disabled>Select category</option>
                        <option>Production</option>
                        <option>Machines</option>
                        <option>Materials</option>
                        <option>Operations</option>
                    </select>
                </div>
                <div class="col-12">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">Description (Optional)</label>
                    <textarea class="form-control" rows="3" placeholder="Enter report description (optional)" style="font-size: 0.85rem;"></textarea>
                </div>
            </div>
        </div>

        <!-- Section 2: Report Period -->
        <div class="card border-0 shadow-sm rounded-4 p-4">
            <div class="d-flex align-items-center gap-2 mb-3">
                <i class="bi bi-calendar3 text-primary fs-5"></i>
                <h6 class="fw-bold mb-0">Report Period</h6>
            </div>
            <div class="row g-3">
                <div class="col-md-4">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">From Date</label>
                    <input type="date" class="form-control" style="font-size: 0.85rem;" />
                </div>
                <div class="col-md-4">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">To Date</label>
                    <input type="date" class="form-control" style="font-size: 0.85rem;" />
                </div>
                <div class="col-md-4">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">Period</label>
                    <input type="text" class="form-control" placeholder="Enter period" style="font-size: 0.85rem;" />
                </div>
            </div>
        </div>

        <!-- Section 3: Filters (Optional) -->
        <div class="card border-0 shadow-sm rounded-4 p-4">
            <div class="d-flex align-items-center gap-2 mb-3">
                <i class="bi bi-funnel text-primary fs-5"></i>
                <h6 class="fw-bold mb-0">Filters (Optional)</h6>
            </div>
            <div class="row g-3">
                <div class="col-md-4">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">Machine</label>
                    <input type="text" class="form-control" placeholder="Enter machine" style="font-size: 0.85rem;" />
                </div>
                <div class="col-md-4">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">Department</label>
                    <input type="text" class="form-control" placeholder="Enter department" style="font-size: 0.85rem;" />
                </div>
                <div class="col-md-4">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">Status</label>
                    <input type="text" class="form-control" placeholder="Enter status" style="font-size: 0.85rem;" />
                </div>
            </div>
        </div>

        <!-- Section 4: Report Settings -->
        <div class="card border-0 shadow-sm rounded-4 p-4">
            <div class="d-flex align-items-center gap-2 mb-3">
                <i class="bi bi-gear text-primary fs-5"></i>
                <h6 class="fw-bold mb-0">Report Settings</h6>
            </div>
            <div class="row g-3">
                <div class="col-md-4">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">Format</label>
                    <select class="form-select" style="font-size: 0.85rem;">
                        <option selected disabled>Enter format</option>
                        <option>PDF Document (.pdf)</option>
                        <option>Excel Spreadsheet (.xlsx)</option>
                        <option>CSV Data (.csv)</option>
                    </select>
                </div>
            </div>
        </div>
    </div>

    <!-- Bottom Full Width Create Report Button -->
    <div class="d-grid mb-5">
        <button type="button" class="btn btn-primary py-2 rounded-3 fw-bold d-flex justify-content-center align-items-center gap-2" style="background-color: #4379ee; border-color: #4379ee;">
            <i class="bi bi-plus-lg fs-5"></i> Create Report
        </button>
    </div>
</asp:Content>
