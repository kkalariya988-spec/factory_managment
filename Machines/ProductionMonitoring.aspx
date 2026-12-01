<%@ Page Title="Production Monitoring" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ProductionMonitoring.aspx.cs" Inherits="factorymanagment.Machines.ProductionMonitoring" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">Production Monitoring</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Real-time machine utilization and active job output</div>
        </div>
    </div>

    <div class="card border-0 shadow-sm rounded-4">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table align-middle mb-0" style="font-size: 0.9rem;">
                    <thead class="table-light">
                        <tr>
                            <th class="ps-4">Machine ID</th>
                            <th>Machine Name</th>
                            <th>Production Line</th>
                            <th>Status</th>
                            <th>Utilization</th>
                            <th>Active Jobs</th>
                            <th class="pe-4">Planned Units</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptMonitoring" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td class="ps-4 fw-semibold"><%# Eval("MachineId") %></td>
                                    <td><%# Eval("MachineName") %></td>
                                    <td><%# Eval("ProductionLine") %></td>
                                    <td><span class="badge bg-primary-subtle text-primary"><%# Eval("Status") %></span></td>
                                    <td><%# Eval("UtilizationRate") %>%</td>
                                    <td><%# Eval("ActiveJobs") %></td>
                                    <td class="pe-4"><%# Eval("PlannedUnits") %></td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</asp:Content>
