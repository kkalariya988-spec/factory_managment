<%@ Page Title="Reports & Analytics" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="factorymanagment.ReportsAnalytics.Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">Reports &amp; Analytics</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Aggregated factory performance, utilization, and quality metrics</div>
        </div>
    </div>

    <div class="row g-3 mb-4 row-cols-1 row-cols-md-4">
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 p-3 h-100">
                <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Total Production Orders</div>
                <h3 class="mb-0 fw-bold mt-1"><asp:Label ID="lblTotalOrders" runat="server" Text="0" /></h3>
            </div>
        </div>
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 p-3 h-100">
                <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Completed Orders</div>
                <h3 class="mb-0 fw-bold text-success mt-1"><asp:Label ID="lblCompletedOrders" runat="server" Text="0" /></h3>
            </div>
        </div>
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 p-3 h-100">
                <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Avg. Machine Utilization</div>
                <h3 class="mb-0 fw-bold text-primary mt-1"><asp:Label ID="lblAvgUtilization" runat="server" Text="0%" /></h3>
            </div>
        </div>
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 p-3 h-100">
                <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Quality Pass Rate</div>
                <h3 class="mb-0 fw-bold text-info mt-1"><asp:Label ID="lblQualityPassRate" runat="server" Text="100%" /></h3>
            </div>
        </div>
    </div>

    <div class="card border-0 shadow-sm rounded-4">
        <div class="card-header bg-white border-0 pt-3 px-4">
            <h6 class="fw-bold mb-0">Production Summary by Status</h6>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table align-middle mb-0" style="font-size: 0.9rem;">
                    <thead class="table-light">
                        <tr>
                            <th class="ps-4">Status</th>
                            <th>Order Count</th>
                            <th>Total Target Qty</th>
                            <th class="pe-4">Total Completed Qty</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptProductionSummary" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td class="ps-4 fw-semibold"><%# Eval("Status") %></td>
                                    <td><%# Eval("OrderCount") %></td>
                                    <td><%# Eval("TotalTarget") %></td>
                                    <td class="pe-4"><%# Eval("TotalCompleted") %></td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</asp:Content>
