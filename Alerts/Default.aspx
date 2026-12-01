<%@ Page Title="System Alerts" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="factorymanagment.Alerts.Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">System Alerts</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Monitor low stock, machine downtime, and quality alerts</div>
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
                            <th class="ps-4">Type</th>
                            <th>Severity</th>
                            <th>Message</th>
                            <th>Created</th>
                            <th>Status</th>
                            <th class="text-end pe-4">Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptAlerts" runat="server" OnItemCommand="rptAlerts_ItemCommand">
                            <ItemTemplate>
                                <tr>
                                    <td class="ps-4 fw-semibold"><%# Eval("AlertType") %></td>
                                    <td><span class="badge bg-danger-subtle text-danger"><%# Eval("Severity") %></span></td>
                                    <td><%# Eval("Message") %></td>
                                    <td><%# Convert.ToDateTime(Eval("CreatedAt")).ToString("yyyy-MM-dd HH:mm") %></td>
                                    <td>
                                        <span class='badge rounded-pill <%# Convert.ToBoolean(Eval("IsResolved")) ? "bg-success-subtle text-success" : "bg-warning-subtle text-warning" %>'>
                                            <%# Convert.ToBoolean(Eval("IsResolved")) ? "Resolved" : "Active" %>
                                        </span>
                                    </td>
                                    <td class="text-end pe-4">
                                        <asp:LinkButton ID="btnResolve" runat="server" CommandName="ResolveAlert" CommandArgument='<%# Eval("AlertId") %>'
                                            Visible='<%# !Convert.ToBoolean(Eval("IsResolved")) %>' CssClass="btn btn-sm btn-outline-success">
                                            Resolve
                                        </asp:LinkButton>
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
