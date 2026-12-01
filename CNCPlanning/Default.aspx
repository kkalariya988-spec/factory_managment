<%@ Page Title="CNC Planning" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="factorymanagment.CNCPlanning.Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">CNC Planning</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Schedule and track CNC machining jobs</div>
        </div>
        <button type="button" class="btn btn-primary rounded-3 px-3 py-2" data-bs-toggle="modal" data-bs-target="#addPlanModal">
            <i class="bi bi-plus-lg me-1"></i> New CNC Plan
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
                            <th class="ps-4">Plan ID</th>
                            <th>Part / Job Name</th>
                            <th>Machine</th>
                            <th>Material</th>
                            <th>Qty</th>
                            <th>Start Date</th>
                            <th>Due Date</th>
                            <th>Progress</th>
                            <th class="pe-4">Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptPlans" runat="server" OnItemCommand="rptPlans_ItemCommand" OnItemDataBound="rptPlans_ItemDataBound">
                            <ItemTemplate>
                                <tr>
                                    <td class="ps-4 fw-semibold"><%# Eval("PlanId") %></td>
                                    <td><%# Eval("PartJobName") %></td>
                                    <td><%# Eval("MachineName") %></td>
                                    <td><%# Eval("MaterialName") == DBNull.Value ? "-" : Eval("MaterialName") %></td>
                                    <td><%# Eval("Quantity") %></td>
                                    <td><%# Convert.ToDateTime(Eval("StartDate")).ToString("yyyy-MM-dd") %></td>
                                    <td><%# Convert.ToDateTime(Eval("DueDate")).ToString("yyyy-MM-dd") %></td>
                                    <td><%# Eval("ProgressPercentage") %>%</td>
                                    <td class="pe-4">
                                        <div class="d-flex align-items-center gap-2">
                                            <asp:DropDownList ID="ddlRowStatus" runat="server" CssClass="form-select form-select-sm" style="width: 140px;">
                                                <asp:ListItem Value="Not Started" Text="Not Started" />
                                                <asp:ListItem Value="In Progress" Text="In Progress" />
                                                <asp:ListItem Value="Pending" Text="Pending" />
                                                <asp:ListItem Value="Completed" Text="Completed" />
                                            </asp:DropDownList>
                                            <asp:LinkButton ID="btnUpdateStatus" runat="server" CommandName="UpdateStatus" CommandArgument='<%# Eval("PlanId") %>' CssClass="btn btn-sm btn-outline-primary" ToolTip="Save Status">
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

    <!-- Add Plan Modal -->
    <div class="modal fade" id="addPlanModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content rounded-4 border-0 shadow">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold">Create CNC Plan</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Plan ID</label>
                        <asp:TextBox ID="txtPlanId" runat="server" CssClass="form-control" placeholder="e.g. PLAN-2405" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Part / Job Name</label>
                        <asp:TextBox ID="txtPartJobName" runat="server" CssClass="form-control" placeholder="e.g. Turbine Shaft" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Machine</label>
                        <asp:DropDownList ID="ddlMachine" runat="server" CssClass="form-select" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Material (Optional)</label>
                        <asp:DropDownList ID="ddlMaterial" runat="server" CssClass="form-select" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Quantity</label>
                        <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" TextMode="Number" />
                    </div>
                    <div class="row g-2">
                        <div class="col-md-6 mb-3">
                            <label class="form-label fw-semibold">Start Date</label>
                            <asp:TextBox ID="txtStartDate" runat="server" CssClass="form-control" TextMode="Date" />
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label fw-semibold">Due Date</label>
                            <asp:TextBox ID="txtDueDate" runat="server" CssClass="form-control" TextMode="Date" />
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnAddPlan" runat="server" Text="Create Plan" CssClass="btn btn-primary" OnClick="btnAddPlan_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
