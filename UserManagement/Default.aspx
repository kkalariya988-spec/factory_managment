<%@ Page Title="User Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="factorymanagment.UserManagement.Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">User Management</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Manage and control system users and their access</div>
        </div>
        <button type="button" class="btn btn-primary rounded-3 px-3 py-2" data-bs-toggle="modal" data-bs-target="#addUserModal">
            <i class="bi bi-person-plus-fill me-1"></i> Add User
        </button>
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-info mb-3">
        <asp:Label ID="lblAlert" runat="server" />
    </asp:Panel>

    <!-- Top Search Bar -->
    <div class="row mb-4">
        <div class="col-md-8 col-lg-6">
            <div class="d-flex align-items-center gap-2">
                <div class="input-group bg-white rounded-3 shadow-sm border px-2 py-1 flex-grow-1">
                    <span class="input-group-text bg-transparent border-0 text-muted ps-1">
                        <i class="bi bi-search"></i>
                    </span>
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control border-0 shadow-none bg-transparent" placeholder="Search users, roles, or employee ID" style="font-size: 0.9rem;" />
                </div>
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-outline-primary rounded-3 px-3 py-2" OnClick="btnSearch_Click" />
            </div>
        </div>
    </div>

    <!-- Top Metric Cards -->
    <div class="row mb-4 g-3 row-cols-1 row-cols-md-4">
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #dbeafe; color: #2563eb; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-people-fill"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold" style="color: #1e3a8a;"><asp:Label ID="lblTotalUsers" runat="server" Text="0" /></h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Total Users</div>
                </div>
            </div>
        </div>
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #dcfce7; color: #16a34a; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-check-circle-fill"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold" style="color: #15803d;"><asp:Label ID="lblActiveUsers" runat="server" Text="0" /></h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Active Users</div>
                </div>
            </div>
        </div>
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #fee2e2; color: #dc2626; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-person-x-fill"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold" style="color: #991b1b;"><asp:Label ID="lblInactiveUsers" runat="server" Text="0" /></h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Inactive Users</div>
                </div>
            </div>
        </div>
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #fef3c7; color: #d97706; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-shield-lock-fill"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold" style="color: #92400e;"><asp:Label ID="lblAdminUsers" runat="server" Text="0" /></h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Administrators</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Users Table -->
    <div class="card border-0 shadow-sm rounded-4">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table align-middle mb-0" style="font-size: 0.9rem;">
                    <thead class="table-light">
                        <tr>
                            <th class="ps-4">Employee ID</th>
                            <th>Full Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Role</th>
                            <th>Status</th>
                            <th class="text-end pe-4">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptUsers" runat="server" OnItemCommand="rptUsers_ItemCommand" OnItemDataBound="rptUsers_ItemDataBound">
                            <ItemTemplate>
                                <tr>
                                    <td class="ps-4 fw-semibold"><%# Eval("EmployeeId") %></td>
                                    <td><%# Eval("FullName") %></td>
                                    <td><%# Eval("Email") %></td>
                                    <td><%# Eval("PhoneNumber") %></td>
                                    <td>
                                        <div class="d-flex align-items-center gap-2">
                                            <asp:DropDownList ID="ddlRowRole" runat="server" CssClass="form-select form-select-sm" style="width: 150px;">
                                                <asp:ListItem Value="Admin" Text="Admin" />
                                                <asp:ListItem Value="PlantManager" Text="PlantManager" />
                                                <asp:ListItem Value="Operator" Text="Operator" />
                                                <asp:ListItem Value="QualityInspector" Text="QualityInspector" />
                                                <asp:ListItem Value="InventoryManager" Text="InventoryManager" />
                                            </asp:DropDownList>
                                            <asp:LinkButton ID="btnUpdateRole" runat="server" CommandName="UpdateRole" CommandArgument='<%# Eval("UserId") %>' CssClass="btn btn-sm btn-outline-secondary" ToolTip="Save Role">
                                                <i class="bi bi-check-lg"></i>
                                            </asp:LinkButton>
                                        </div>
                                    </td>
                                    <td>
                                        <span class='badge rounded-pill <%# Convert.ToBoolean(Eval("IsActive")) ? "bg-success-subtle text-success" : "bg-danger-subtle text-danger" %>'>
                                            <%# Convert.ToBoolean(Eval("IsActive")) ? "Active" : "Inactive" %>
                                        </span>
                                    </td>
                                    <td class="text-end pe-4">
                                        <asp:LinkButton ID="btnToggleStatus" runat="server" CommandName="ToggleStatus" CommandArgument='<%# Eval("UserId") %>' CssClass='<%# Convert.ToBoolean(Eval("IsActive")) ? "btn btn-sm btn-outline-danger" : "btn btn-sm btn-outline-success" %>'>
                                            <%# Convert.ToBoolean(Eval("IsActive")) ? "Deactivate" : "Activate" %>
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

    <!-- Add User Modal -->
    <div class="modal fade" id="addUserModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content rounded-4 border-0 shadow">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold">Add New User</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Employee ID</label>
                        <asp:TextBox ID="txtNewEmployeeId" runat="server" CssClass="form-control" placeholder="e.g. EMP-105" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Full Name</label>
                        <asp:TextBox ID="txtNewFullName" runat="server" CssClass="form-control" placeholder="John Doe" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Email</label>
                        <asp:TextBox ID="txtNewEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="john@factory.com" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Phone Number</label>
                        <asp:TextBox ID="txtNewPhone" runat="server" CssClass="form-control" placeholder="+1 555-0199" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Role</label>
                        <asp:DropDownList ID="ddlNewRole" runat="server" CssClass="form-select">
                            <asp:ListItem Value="Operator" Text="Operator" />
                            <asp:ListItem Value="PlantManager" Text="PlantManager" />
                            <asp:ListItem Value="QualityInspector" Text="QualityInspector" />
                            <asp:ListItem Value="InventoryManager" Text="InventoryManager" />
                            <asp:ListItem Value="Admin" Text="Admin" />
                        </asp:DropDownList>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Initial Password</label>
                        <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control" TextMode="Password" />
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnAddUser" runat="server" Text="Create User" CssClass="btn btn-primary" OnClick="btnAddUser_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
