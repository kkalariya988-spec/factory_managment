<%@ Page Title="Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="factorymanagment.Profile.Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">Profile</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Manage your account information and security</div>
        </div>
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-info mb-3">
        <asp:Label ID="lblAlert" runat="server" />
    </asp:Panel>

    <!-- Top Profile Banner Card -->
    <div class="card border-0 shadow-sm rounded-4 p-4 mb-4">
        <div class="d-flex align-items-center gap-4">
            <div class="rounded-circle bg-primary bg-opacity-10 text-primary d-flex justify-content-center align-items-center" style="width: 72px; height: 72px; font-size: 2rem;">
                <i class="bi bi-person-fill"></i>
            </div>
            <div>
                <h5 class="mb-1 fw-bold"><asp:Label ID="lblDisplayName" runat="server" /></h5>
                <div class="text-muted" style="font-size: 0.9rem;">
                    Role: <span class="badge bg-primary-subtle text-primary"><asp:Label ID="lblDisplayRole" runat="server" /></span>
                    &nbsp;|&nbsp; Employee ID: <strong><asp:Label ID="lblEmployeeId" runat="server" /></strong>
                </div>
            </div>
        </div>
    </div>

    <div class="row g-4">
        <!-- Profile Information -->
        <div class="col-md-6">
            <div class="card border-0 shadow-sm rounded-4 p-4 h-100">
                <h6 class="fw-bold mb-3">Personal Information</h6>
                <div class="mb-3">
                    <label class="form-label fw-semibold">Full Name</label>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" />
                </div>
                <div class="mb-3">
                    <label class="form-label fw-semibold">Email</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" ReadOnly="true" />
                </div>
                <div class="mb-3">
                    <label class="form-label fw-semibold">Phone Number</label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" />
                </div>
                <asp:Button ID="btnSaveProfile" runat="server" Text="Save Changes" CssClass="btn btn-primary" OnClick="btnSaveProfile_Click" />
            </div>
        </div>

        <!-- Change Password -->
        <div class="col-md-6">
            <div class="card border-0 shadow-sm rounded-4 p-4 h-100">
                <h6 class="fw-bold mb-3">Change Password</h6>
                <div class="mb-3">
                    <label class="form-label fw-semibold">Current Password</label>
                    <asp:TextBox ID="txtCurrentPassword" runat="server" CssClass="form-control" TextMode="Password" />
                </div>
                <div class="mb-3">
                    <label class="form-label fw-semibold">New Password</label>
                    <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control" TextMode="Password" />
                </div>
                <div class="mb-3">
                    <label class="form-label fw-semibold">Confirm New Password</label>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" TextMode="Password" />
                </div>
                <asp:Button ID="btnChangePassword" runat="server" Text="Update Password" CssClass="btn btn-outline-primary" OnClick="btnChangePassword_Click" />
            </div>
        </div>
    </div>
</asp:Content>
