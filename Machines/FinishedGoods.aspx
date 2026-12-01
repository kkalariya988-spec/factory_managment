<%@ Page Title="Finished Goods" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="FinishedGoods.aspx.cs" Inherits="factorymanagment.Machines.FinishedGoods" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">Finished Goods Inventory</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Track completed products ready for dispatch</div>
        </div>
        <button type="button" class="btn btn-primary rounded-3 px-3 py-2" data-bs-toggle="modal" data-bs-target="#addGoodModal">
            <i class="bi bi-plus-lg me-1"></i> Add Finished Good
        </button>
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-info mb-3">
        <asp:Label ID="lblAlert" runat="server" />
    </asp:Panel>

    <div class="card border-0 shadow-sm rounded-4">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table align-middle mb-0" style="font-size: 0.9rem;">
                    <thead class="table-light">
                        <tr>
                            <th class="ps-4">SKU Code</th>
                            <th>Product Name</th>
                            <th>Batch #</th>
                            <th>In Stock</th>
                            <th>Warehouse Location</th>
                            <th class="pe-4">Mfg. Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptFinishedGoods" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td class="ps-4 fw-semibold"><%# Eval("SkuCode") %></td>
                                    <td><%# Eval("ProductName") %></td>
                                    <td><%# Eval("BatchNumber") %></td>
                                    <td><%# Eval("QuantityInStock") %></td>
                                    <td><%# Eval("WarehouseLocation") == DBNull.Value ? "-" : Eval("WarehouseLocation") %></td>
                                    <td class="pe-4"><%# Convert.ToDateTime(Eval("ManufacturingDate")).ToString("yyyy-MM-dd") %></td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Add Finished Good Modal -->
    <div class="modal fade" id="addGoodModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content rounded-4 border-0 shadow">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold">Add Finished Good</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">SKU Code</label>
                        <asp:TextBox ID="txtSkuCode" runat="server" CssClass="form-control" placeholder="e.g. FG-8805" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Product Name</label>
                        <asp:TextBox ID="txtProductName" runat="server" CssClass="form-control" />
                    </div>
                    <div class="row g-2 mb-3">
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Batch Number</label>
                            <asp:TextBox ID="txtBatchNumber" runat="server" CssClass="form-control" placeholder="e.g. B-2026-01" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Quantity In Stock</label>
                            <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" TextMode="Number" />
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Warehouse Location</label>
                        <asp:TextBox ID="txtWarehouseLocation" runat="server" CssClass="form-control" placeholder="e.g. Rack A-12" />
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnAddGood" runat="server" Text="Save" CssClass="btn btn-primary" OnClick="btnAddGood_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
