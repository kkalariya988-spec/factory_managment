<%@ Page Title="Inventory" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Inventory.aspx.cs" Inherits="factorymanagment.Materials.Inventory" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">Inventory &amp; Stock Levels</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Track stock thresholds and adjust quantities</div>
        </div>
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-success mb-3">
        <asp:Label ID="lblAlert" runat="server" />
    </asp:Panel>

    <div class="card border-0 shadow-sm rounded-4">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table align-middle mb-0" style="font-size: 0.9rem;">
                    <thead class="table-light">
                        <tr>
                            <th class="ps-4">Item Code</th>
                            <th>Material</th>
                            <th>Category</th>
                            <th>Reorder Level</th>
                            <th>Status</th>
                            <th class="pe-4">Current Stock</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptInventory" runat="server" OnItemCommand="rptInventory_ItemCommand">
                            <ItemTemplate>
                                <tr>
                                    <td class="ps-4 fw-semibold"><%# Eval("ItemCode") %></td>
                                    <td><%# Eval("MaterialName") %></td>
                                    <td><%# Eval("Category") %></td>
                                    <td><%# Eval("ReorderLevel") %> <%# Eval("UnitOfMeasure") %></td>
                                    <td>
                                        <span class='badge rounded-pill <%# Convert.ToInt32(Eval("CurrentStock")) <= Convert.ToInt32(Eval("ReorderLevel")) ? "bg-danger-subtle text-danger" : "bg-success-subtle text-success" %>'>
                                            <%# Convert.ToInt32(Eval("CurrentStock")) <= Convert.ToInt32(Eval("ReorderLevel")) ? "Low Stock" : "Healthy" %>
                                        </span>
                                    </td>
                                    <td class="pe-4">
                                        <div class="d-flex align-items-center gap-2">
                                            <asp:TextBox ID="txtRowStock" runat="server" CssClass="form-control form-control-sm" TextMode="Number" Text='<%# Eval("CurrentStock") %>' style="width: 100px;" />
                                            <asp:LinkButton ID="btnUpdateStock" runat="server" CommandName="UpdateStock" CommandArgument='<%# Eval("MaterialId") %>' CssClass="btn btn-sm btn-outline-primary" ToolTip="Save Stock">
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
</asp:Content>
