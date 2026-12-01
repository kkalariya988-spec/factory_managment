<%@ Page Title="Dispatch Tracking" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DispatchTracking.aspx.cs" Inherits="factorymanagment.Machines.DispatchTracking" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">Dispatch Tracking</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Manage outgoing shipments and delivery status</div>
        </div>
        <button type="button" class="btn btn-primary rounded-3 px-3 py-2" data-bs-toggle="modal" data-bs-target="#addDispatchModal">
            <i class="bi bi-truck me-1"></i> New Dispatch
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
                            <th class="ps-4">Dispatch ID</th>
                            <th>Product</th>
                            <th>Customer</th>
                            <th>Destination</th>
                            <th>Qty</th>
                            <th>Tracking #</th>
                            <th class="pe-4">Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptDispatches" runat="server" OnItemCommand="rptDispatches_ItemCommand" OnItemDataBound="rptDispatches_ItemDataBound">
                            <ItemTemplate>
                                <tr>
                                    <td class="ps-4 fw-semibold"><%# Eval("DispatchId") %></td>
                                    <td><%# Eval("ProductName") %></td>
                                    <td><%# Eval("CustomerName") %></td>
                                    <td><%# Eval("Destination") %></td>
                                    <td><%# Eval("DispatchedQuantity") %></td>
                                    <td><%# Eval("TrackingNumber") == DBNull.Value ? "-" : Eval("TrackingNumber") %></td>
                                    <td class="pe-4">
                                        <div class="d-flex align-items-center gap-2">
                                            <asp:DropDownList ID="ddlRowStatus" runat="server" CssClass="form-select form-select-sm" style="width: 130px;">
                                                <asp:ListItem Value="Pending" Text="Pending" />
                                                <asp:ListItem Value="In Transit" Text="In Transit" />
                                                <asp:ListItem Value="Delivered" Text="Delivered" />
                                                <asp:ListItem Value="Returned" Text="Returned" />
                                            </asp:DropDownList>
                                            <asp:LinkButton ID="btnUpdateStatus" runat="server" CommandName="UpdateStatus" CommandArgument='<%# Eval("DispatchId") %>' CssClass="btn btn-sm btn-outline-primary" ToolTip="Save Status">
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

    <!-- Add Dispatch Modal -->
    <div class="modal fade" id="addDispatchModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content rounded-4 border-0 shadow">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold">Create Dispatch</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Dispatch ID</label>
                        <asp:TextBox ID="txtDispatchId" runat="server" CssClass="form-control" placeholder="e.g. DSP-505" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Finished Good (SKU)</label>
                        <asp:DropDownList ID="ddlSkuCode" runat="server" CssClass="form-select" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Customer Name</label>
                        <asp:TextBox ID="txtCustomerName" runat="server" CssClass="form-control" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Destination</label>
                        <asp:TextBox ID="txtDestination" runat="server" CssClass="form-control" />
                    </div>
                    <div class="row g-2 mb-3">
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Quantity</label>
                            <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" TextMode="Number" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Tracking Number</label>
                            <asp:TextBox ID="txtTrackingNumber" runat="server" CssClass="form-control" />
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnAddDispatch" runat="server" Text="Create Dispatch" CssClass="btn btn-primary" OnClick="btnAddDispatch_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
