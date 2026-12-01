<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="factorymanagment._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">Factory Dashboard</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Live overview of machines, production, inventory, and alerts</div>
        </div>
    </div>

    <!-- KPI Cards -->
    <div class="row g-3 mb-4 row-cols-1 row-cols-md-4">
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 p-3 h-100 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 54px; height: 54px; background-color: #dbeafe; color: #2563eb; font-size: 1.5rem;">
                    <i class="bi bi-cpu-fill"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold"><asp:Label ID="lblActiveMachines" runat="server" Text="0" /></h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Active Machines</div>
                </div>
            </div>
        </div>
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 p-3 h-100 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 54px; height: 54px; background-color: #dcfce7; color: #16a34a; font-size: 1.5rem;">
                    <i class="bi bi-gear-wide-connected"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold"><asp:Label ID="lblProductionOrders" runat="server" Text="0" /></h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Open Production Orders</div>
                </div>
            </div>
        </div>
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 p-3 h-100 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 54px; height: 54px; background-color: #fef3c7; color: #d97706; font-size: 1.5rem;">
                    <i class="bi bi-box-seam-fill"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold"><asp:Label ID="lblLowStockCount" runat="server" Text="0" /></h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Low-Stock Materials</div>
                </div>
            </div>
        </div>
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 p-3 h-100 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 54px; height: 54px; background-color: #fee2e2; color: #dc2626; font-size: 1.5rem;">
                    <i class="bi bi-exclamation-triangle-fill"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold"><asp:Label ID="lblActiveAlerts" runat="server" Text="0" /></h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Unresolved Alerts</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Quick Actions -->
    <div class="row g-3 mb-4 row-cols-2 row-cols-md-4">
        <div class="col">
            <a href="~/Materials/Default.aspx" runat="server" class="card border text-decoration-none text-center p-3 h-100 rounded-3 shadow-none" style="border-color: #e2e8f0;">
                <i class="bi bi-layers fs-3 text-primary mb-2"></i>
                <div class="fw-semibold text-dark">Materials</div>
            </a>
        </div>
        <div class="col">
            <a href="~/Production/Default.aspx" runat="server" class="card border text-decoration-none text-center p-3 h-100 rounded-3 shadow-none" style="border-color: #e2e8f0;">
                <i class="bi bi-hammer fs-3 text-success mb-2"></i>
                <div class="fw-semibold text-dark">Production</div>
            </a>
        </div>
        <div class="col">
            <a href="~/ReportsAnalytics/Default.aspx" runat="server" class="card border text-decoration-none text-center p-3 h-100 rounded-3 shadow-none" style="border-color: #e2e8f0;">
                <i class="bi bi-bar-chart-line fs-3 text-warning mb-2"></i>
                <div class="fw-semibold text-dark">Reports &amp; Analytics</div>
            </a>
        </div>
        <div class="col">
            <a href="~/Materials/Inventory.aspx" runat="server" class="card border text-decoration-none text-center p-3 h-100 rounded-3 shadow-none" style="border-color: #e2e8f0;">
                <i class="bi bi-boxes fs-3 text-info mb-2"></i>
                <div class="fw-semibold text-dark">Inventory</div>
            </a>
        </div>
    </div>

    <div class="row g-4">
        <!-- Recent Production Orders -->
        <div class="col-lg-7">
            <div class="card border-0 shadow-sm rounded-4 h-100">
                <div class="card-header bg-white border-0 pt-3 px-4">
                    <h6 class="fw-bold mb-0">Recent Production Orders</h6>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table align-middle mb-0" style="font-size: 0.9rem;">
                            <thead class="table-light">
                                <tr>
                                    <th class="ps-4">Order #</th>
                                    <th>Product</th>
                                    <th>Progress</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptRecentOrders" runat="server">
                                    <ItemTemplate>
                                        <tr>
                                            <td class="ps-4 fw-semibold"><%# Eval("OrderNumber") %></td>
                                            <td><%# Eval("ProductName") %></td>
                                            <td><%# Eval("CompletedQuantity") %> / <%# Eval("TargetQuantity") %></td>
                                            <td><span class="badge bg-primary-subtle text-primary"><%# Eval("Status") %></span></td>
                                        </tr>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <!-- Recent Alerts -->
        <div class="col-lg-5">
            <div class="card border-0 shadow-sm rounded-4 h-100">
                <div class="card-header bg-white border-0 pt-3 px-4">
                    <h6 class="fw-bold mb-0">Active System Alerts</h6>
                </div>
                <div class="card-body">
                    <asp:Repeater ID="rptRecentAlerts" runat="server">
                        <ItemTemplate>
                            <div class="border-bottom pb-2 mb-2">
                                <div class="d-flex justify-content-between">
                                    <span class="fw-semibold"><%# Eval("AlertType") %></span>
                                    <span class="badge bg-danger-subtle text-danger"><%# Eval("Severity") %></span>
                                </div>
                                <div class="text-muted" style="font-size: 0.85rem;"><%# Eval("Message") %></div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
