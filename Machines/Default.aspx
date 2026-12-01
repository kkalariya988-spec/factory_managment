<%@ Page Title="Machines" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="factorymanagment.Machines.Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">Machines &amp; Equipment</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Monitor machine status, utilization, and production lines</div>
        </div>
        <a href="~/Machines/AddMachine.aspx" runat="server" class="btn btn-primary rounded-3 px-3 py-2">
            <i class="bi bi-plus-lg me-1"></i> Add Machine
        </a>
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-success mb-3">
        <asp:Label ID="lblAlert" runat="server" />
    </asp:Panel>

    <div class="row g-3 mb-4 row-cols-1 row-cols-md-4">
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 p-3 h-100">
                <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Total Machines</div>
                <h3 class="mb-0 fw-bold mt-1"><asp:Label ID="lblTotalMachines" runat="server" Text="0" /></h3>
            </div>
        </div>
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 p-3 h-100">
                <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Online</div>
                <h3 class="mb-0 fw-bold text-success mt-1"><asp:Label ID="lblOnlineMachines" runat="server" Text="0" /></h3>
            </div>
        </div>
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 p-3 h-100">
                <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Maintenance</div>
                <h3 class="mb-0 fw-bold text-warning mt-1"><asp:Label ID="lblMaintenanceMachines" runat="server" Text="0" /></h3>
            </div>
        </div>
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 p-3 h-100">
                <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Stopped / Offline</div>
                <h3 class="mb-0 fw-bold text-danger mt-1"><asp:Label ID="lblOfflineMachines" runat="server" Text="0" /></h3>
            </div>
        </div>
    </div>

    <div class="card border-0 shadow-sm rounded-4">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table align-middle mb-0" style="font-size: 0.9rem;">
                    <thead class="table-light">
                        <tr>
                            <th class="ps-4">Machine ID</th>
                            <th>Name</th>
                            <th>Type</th>
                            <th>Production Line</th>
                            <th>Area</th>
                            <th>Utilization</th>
                            <th class="pe-4">Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptMachines" runat="server" OnItemCommand="rptMachines_ItemCommand" OnItemDataBound="rptMachines_ItemDataBound">
                            <ItemTemplate>
                                <tr>
                                    <td class="ps-4 fw-semibold"><%# Eval("MachineId") %></td>
                                    <td><%# Eval("MachineName") %></td>
                                    <td><%# Eval("MachineType") %></td>
                                    <td><%# Eval("ProductionLine") %></td>
                                    <td><%# Eval("Area") %></td>
                                    <td><%# Eval("UtilizationRate") %>%</td>
                                    <td class="pe-4">
                                        <div class="d-flex align-items-center gap-2">
                                            <asp:DropDownList ID="ddlRowStatus" runat="server" CssClass="form-select form-select-sm" style="width: 140px;">
                                                <asp:ListItem Value="Online" Text="Online" />
                                                <asp:ListItem Value="Maintenance" Text="Maintenance" />
                                                <asp:ListItem Value="Stopped" Text="Stopped" />
                                                <asp:ListItem Value="Offline" Text="Offline" />
                                            </asp:DropDownList>
                                            <asp:LinkButton ID="btnUpdateStatus" runat="server" CommandName="UpdateStatus" CommandArgument='<%# Eval("MachineId") %>' CssClass="btn btn-sm btn-outline-primary" ToolTip="Save Status">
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
