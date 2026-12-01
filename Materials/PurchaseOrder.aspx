<%@ Page Title="Purchase Orders" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PurchaseOrder.aspx.cs" Inherits="factorymanagment.Materials.PurchaseOrder" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">Purchase Orders</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Create and track material purchase orders</div>
        </div>
        <button type="button" class="btn btn-primary rounded-3 px-3 py-2" data-bs-toggle="modal" data-bs-target="#addOrderModal">
            <i class="bi bi-plus-lg me-1"></i> New Purchase Order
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
                            <th class="ps-4">Order #</th>
                            <th>Supplier</th>
                            <th>Order Date</th>
                            <th>Expected Delivery</th>
                            <th>Total Amount</th>
                            <th class="pe-4">Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptOrders" runat="server" OnItemCommand="rptOrders_ItemCommand" OnItemDataBound="rptOrders_ItemDataBound">
                            <ItemTemplate>
                                <tr>
                                    <td class="ps-4 fw-semibold"><%# Eval("OrderNumber") %></td>
                                    <td><%# Eval("SupplierName") %></td>
                                    <td><%# Convert.ToDateTime(Eval("OrderDate")).ToString("yyyy-MM-dd") %></td>
                                    <td><%# Eval("ExpectedDeliveryDate") == DBNull.Value ? "-" : Convert.ToDateTime(Eval("ExpectedDeliveryDate")).ToString("yyyy-MM-dd") %></td>
                                    <td>$<%# Convert.ToDecimal(Eval("TotalAmount")).ToString("N2") %></td>
                                    <td class="pe-4">
                                        <div class="d-flex align-items-center gap-2">
                                            <asp:DropDownList ID="ddlRowStatus" runat="server" CssClass="form-select form-select-sm" style="width: 130px;">
                                                <asp:ListItem Value="Pending" Text="Pending" />
                                                <asp:ListItem Value="Approved" Text="Approved" />
                                                <asp:ListItem Value="Shipped" Text="Shipped" />
                                                <asp:ListItem Value="Received" Text="Received" />
                                                <asp:ListItem Value="Cancelled" Text="Cancelled" />
                                            </asp:DropDownList>
                                            <asp:LinkButton ID="btnUpdateStatus" runat="server" CommandName="UpdateStatus" CommandArgument='<%# Eval("OrderNumber") %>' CssClass="btn btn-sm btn-outline-primary" ToolTip="Save Status">
                                                <i class="bi bi-check-lg"></i>
                                            </asp:LinkButton>
                                        </div>
                                    </td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Add Order Modal -->
    <div class="modal fade" id="addOrderModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content rounded-4 border-0 shadow">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold">Create Purchase Order</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Order Number</label>
                        <asp:TextBox ID="txtOrderNumber" runat="server" CssClass="form-control" placeholder="e.g. PO-1240" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Supplier</label>
                        <asp:DropDownList ID="ddlSupplier" runat="server" CssClass="form-select" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Expected Delivery Date</label>
                        <asp:TextBox ID="txtExpectedDate" runat="server" CssClass="form-control" TextMode="Date" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Total Amount ($)</label>
                        <asp:TextBox ID="txtTotalAmount" runat="server" CssClass="form-control" Text="0.00" />
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnAddOrder" runat="server" Text="Create Order" CssClass="btn btn-primary" OnClick="btnAddOrder_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
