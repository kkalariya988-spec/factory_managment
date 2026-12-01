<%@ Page Title="Materials" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="factorymanagment.Materials.Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">Materials Overview</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Monitor raw materials, consumables, and stock value</div>
        </div>
        <a href="~/Materials/Add.aspx" runat="server" class="btn btn-primary rounded-3 px-3 py-2">
            <i class="bi bi-plus-lg me-1"></i> Add Material
        </a>
    </div>

    <div class="row g-3 mb-4 row-cols-1 row-cols-md-3">
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 p-3 h-100">
                <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Total Materials</div>
                <h3 class="mb-0 fw-bold mt-1"><asp:Label ID="lblTotalMaterials" runat="server" Text="0" /></h3>
            </div>
        </div>
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 p-3 h-100">
                <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Low-Stock Items</div>
                <h3 class="mb-0 fw-bold text-danger mt-1"><asp:Label ID="lblLowStockCount" runat="server" Text="0" /></h3>
            </div>
        </div>
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 p-3 h-100">
                <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Total Inventory Value</div>
                <h3 class="mb-0 fw-bold text-success mt-1">$<asp:Label ID="lblTotalValue" runat="server" Text="0.00" /></h3>
            </div>
        </div>
    </div>

    <div class="card border-0 shadow-sm rounded-4">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table align-middle mb-0" style="font-size: 0.9rem;">
                    <thead class="table-light">
                        <tr>
                            <th class="ps-4">Item Code</th>
                            <th>Material Name</th>
                            <th>Category</th>
                            <th>Current Stock</th>
                            <th>Reorder Level</th>
                            <th>Unit</th>
                            <th class="pe-4">Unit Price</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptMaterials" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td class="ps-4 fw-semibold"><%# Eval("ItemCode") %></td>
                                    <td><%# Eval("MaterialName") %></td>
                                    <td><%# Eval("Category") %></td>
                                    <td><%# Eval("CurrentStock") %></td>
                                    <td><%# Eval("ReorderLevel") %></td>
                                    <td><%# Eval("UnitOfMeasure") %></td>
                                    <td class="pe-4">$<%# Convert.ToDecimal(Eval("UnitPrice")).ToString("N2") %></td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</asp:Content>
