<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="factorymanagment._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header with Breadcrumb / Title & User Dropdown -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div class="d-flex align-items-center gap-3">
            <button class="btn btn-white bg-white border shadow-sm rounded-3 px-2 py-1 text-secondary d-md-none" type="button">
                <i class="bi bi-list fs-5"></i>
            </button>
            <div>
                <h4 class="mb-0 fw-bold text-dark">Hi , Admin</h4>
                <div class="text-muted" style="font-size: 0.85rem;">Welcome back to factory monitoring</div>
            </div>
        </div>
        <div class="d-flex align-items-center gap-3">
            <div class="d-flex align-items-center bg-white px-3 py-2 rounded-pill shadow-sm border">
                <div class="bg-primary bg-opacity-10 text-primary rounded-circle d-flex justify-content-center align-items-center me-2" style="width: 32px; height: 32px;">
                    <i class="bi bi-person-fill"></i>
                </div>
                <span class="fw-semibold text-dark" style="font-size: 0.9rem;">Admin <i class="bi bi-chevron-down ms-1" style="font-size: 0.7rem;"></i></span>
            </div>
        </div>
    </div>

    <!-- 4 Top Metric Cards matching Screenshot 2026-10-05 002159.png -->
    <div class="row mb-4 g-3 row-cols-1 row-cols-md-4">
        <!-- Total Machines -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 60px; height: 60px; background-color: #dbeafe; color: #2563eb; font-size: 1.8rem; flex-shrink: 0;">
                    <i class="bi bi-cpu"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.8rem;">Total Machines</div>
                    <h3 class="mb-0 fw-bold text-dark">56</h3>
                    <small class="text-muted" style="font-size: 0.75rem;">All Machines</small>
                </div>
            </div>
        </div>
        <!-- Running Machines -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 60px; height: 60px; background-color: #dcfce7; color: #16a34a; font-size: 1.8rem; flex-shrink: 0;">
                    <i class="bi bi-play-fill"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.8rem;">Running Machines</div>
                    <h3 class="mb-0 fw-bold text-dark">42</h3>
                    <small class="text-success fw-semibold" style="font-size: 0.75rem;">75.0 %</small>
                </div>
            </div>
        </div>
        <!-- Production Today -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 60px; height: 60px; background-color: #f3e8ff; color: #9333ea; font-size: 1.8rem; flex-shrink: 0;">
                    <i class="bi bi-bar-chart-fill"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.8rem;">Production Today</div>
                    <h3 class="mb-0 fw-bold text-dark">8,450</h3>
                    <small class="text-muted" style="font-size: 0.75rem;">Units</small>
                </div>
            </div>
        </div>
        <!-- Low Stock -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 60px; height: 60px; background-color: #fef3c7; color: #d97706; font-size: 1.8rem; flex-shrink: 0;">
                    <i class="bi bi-box-seam"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.8rem;">Low Stock</div>
                    <h3 class="mb-0 fw-bold text-dark">12</h3>
                    <small class="text-warning fw-semibold" style="font-size: 0.75rem;">Items</small>
                </div>
            </div>
        </div>
    </div>

    <!-- Quick Actions Section -->
    <div class="card border-0 shadow-sm rounded-4 mb-4 bg-white p-4">
        <h6 class="fw-bold mb-3 text-dark">Quick Actions</h6>
        <div class="row g-3 row-cols-2 row-cols-md-4">
            <!-- Add Material -->
            <div class="col">
                <a href="~/Materials/Default.aspx" runat="server" class="card border text-decoration-none text-center p-3 h-100 rounded-3 shadow-none hover-shadow" style="border-color: #e2e8f0;">
                    <div class="mx-auto rounded-circle d-flex justify-content-center align-items-center mb-2" style="width: 52px; height: 52px; background-color: #dbeafe; color: #2563eb; font-size: 1.5rem;">
                        <i class="bi bi-plus-lg"></i>
                    </div>
                    <span class="fw-semibold text-dark" style="font-size: 0.9rem;">Add Material</span>
                </a>
            </div>
            <!-- Start Production -->
            <div class="col">
                <a href="~/Production/Default.aspx" runat="server" class="card border text-decoration-none text-center p-3 h-100 rounded-3 shadow-none" style="border-color: #e2e8f0;">
                    <div class="mx-auto rounded-circle d-flex justify-content-center align-items-center mb-2" style="width: 52px; height: 52px; background-color: #dcfce7; color: #16a34a; font-size: 1.5rem;">
                        <i class="bi bi-play-fill"></i>
                    </div>
                    <span class="fw-semibold text-dark" style="font-size: 0.9rem;">Start Production</span>
                </a>
            </div>
            <!-- View Reports -->
            <div class="col">
                <a href="~/ReportsAnalytics/Default.aspx" runat="server" class="card border text-decoration-none text-center p-3 h-100 rounded-3 shadow-none" style="border-color: #e2e8f0;">
                    <div class="mx-auto rounded-circle d-flex justify-content-center align-items-center mb-2" style="width: 52px; height: 52px; background-color: #f3e8ff; color: #9333ea; font-size: 1.5rem;">
                        <i class="bi bi-file-earmark-text"></i>
                    </div>
                    <span class="fw-semibold text-dark" style="font-size: 0.9rem;">View Reports</span>
                </a>
            </div>
            <!-- Stock -->
            <div class="col">
                <a href="~/Materials/Inventory.aspx" runat="server" class="card border text-decoration-none text-center p-3 h-100 rounded-3 shadow-none" style="border-color: #e2e8f0;">
                    <div class="mx-auto rounded-circle d-flex justify-content-center align-items-center mb-2" style="width: 52px; height: 52px; background-color: #fef3c7; color: #d97706; font-size: 1.5rem;">
                        <i class="bi bi-box"></i>
                    </div>
                    <span class="fw-semibold text-dark" style="font-size: 0.9rem;">Stock</span>
                </a>
            </div>
        </div>
    </div>

    <!-- Recent Activities Section -->
    <div class="card border-0 shadow-sm rounded-4 bg-white p-4">
        <h6 class="fw-bold mb-3 text-dark">Recent Activities</h6>
        <div class="d-flex flex-column gap-3">
            <!-- Item 1: Production Completed -->
            <div class="d-flex justify-content-between align-items-center p-3 border rounded-3" style="border-color: #e2e8f0;">
                <div class="d-flex align-items-center gap-3">
                    <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 48px; height: 48px; background-color: #dcfce7; color: #16a34a; font-size: 1.4rem;">
                        <i class="bi bi-gear-wide-connected"></i>
                    </div>
                    <div>
                        <div class="fw-bold text-dark d-flex align-items-center gap-2" style="font-size: 0.92rem;">
                            <span class="rounded-circle bg-success" style="width: 8px; height: 8px;"></span>
                            Production Completed
                        </div>
                        <small class="text-muted" style="font-size: 0.8rem;">Product ID : PRD-1258</small>
                    </div>
                </div>
                <div class="d-flex align-items-center gap-3">
                    <span class="text-muted" style="font-size: 0.8rem;">2 mins ago</span>
                    <span class="badge rounded-pill fw-semibold px-3 py-2" style="background-color: #dcfce7; color: #16a34a; font-size: 0.8rem; border: 1px solid #bbf7d0;">Completed</span>
                </div>
            </div>

            <!-- Item 2: New Purchase Order -->
            <div class="d-flex justify-content-between align-items-center p-3 border rounded-3" style="border-color: #e2e8f0;">
                <div class="d-flex align-items-center gap-3">
                    <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 48px; height: 48px; background-color: #dbeafe; color: #2563eb; font-size: 1.4rem;">
                        <i class="bi bi-cart3"></i>
                    </div>
                    <div>
                        <div class="fw-bold text-dark d-flex align-items-center gap-2" style="font-size: 0.92rem;">
                            <span class="rounded-circle bg-primary" style="width: 8px; height: 8px;"></span>
                            New Purchase Order
                        </div>
                        <small class="text-muted" style="font-size: 0.8rem;">PO ID : PO - 1234</small>
                    </div>
                </div>
                <div class="d-flex align-items-center gap-3">
                    <span class="text-muted" style="font-size: 0.8rem;">15 mins ago</span>
                    <span class="badge rounded-pill fw-semibold px-3 py-2" style="background-color: #dbeafe; color: #2563eb; font-size: 0.8rem; border: 1px solid #bfdbfe;">Received</span>
                </div>
            </div>

            <!-- Item 3: Quality Check -->
            <div class="d-flex justify-content-between align-items-center p-3 border rounded-3" style="border-color: #e2e8f0;">
                <div class="d-flex align-items-center gap-3">
                    <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 48px; height: 48px; background-color: #fef3c7; color: #d97706; font-size: 1.4rem;">
                        <i class="bi bi-shield-check"></i>
                    </div>
                    <div>
                        <div class="fw-bold text-dark d-flex align-items-center gap-2" style="font-size: 0.92rem;">
                            <span class="rounded-circle bg-warning" style="width: 8px; height: 8px;"></span>
                            Quality Check
                        </div>
                        <small class="text-muted" style="font-size: 0.8rem;">Batch ID : B - 4321</small>
                    </div>
                </div>
                <div class="d-flex align-items-center gap-3">
                    <span class="text-muted" style="font-size: 0.8rem;">2 mins ago</span>
                    <span class="badge rounded-pill fw-semibold px-3 py-2" style="background-color: #fef3c7; color: #d97706; font-size: 0.8rem; border: 1px solid #fde68a;">Passed</span>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
