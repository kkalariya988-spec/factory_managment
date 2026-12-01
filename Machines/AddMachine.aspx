<%@ Page Title="Add Machine" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AddMachine.aspx.cs" Inherits="factorymanagment.Machines.AddMachine" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">Add Machine</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Register a new machine into the factory floor</div>
        </div>
        <a href="~/Machines/Default.aspx" runat="server" class="btn btn-outline-secondary rounded-3">Back to Machines</a>
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-danger mb-3">
        <asp:Label ID="lblAlert" runat="server" />
    </asp:Panel>

    <div class="card border-0 shadow-sm rounded-4 p-4">
        <div class="row g-3">
            <div class="col-md-6">
                <label class="form-label fw-semibold">Machine ID *</label>
                <asp:TextBox ID="txtMachineId" runat="server" CssClass="form-control" placeholder="e.g. CNC-05" />
            </div>
            <div class="col-md-6">
                <label class="form-label fw-semibold">Machine Name *</label>
                <asp:TextBox ID="txtMachineName" runat="server" CssClass="form-control" placeholder="e.g. Haas VF-2" />
            </div>
            <div class="col-md-4">
                <label class="form-label fw-semibold">Machine Type</label>
                <asp:DropDownList ID="ddlMachineType" runat="server" CssClass="form-select">
                    <asp:ListItem Value="CNC" Text="CNC" />
                    <asp:ListItem Value="Milling" Text="Milling" />
                    <asp:ListItem Value="Lathe" Text="Lathe" />
                    <asp:ListItem Value="Robotics" Text="Robotics" />
                    <asp:ListItem Value="Casting" Text="Casting" />
                </asp:DropDownList>
            </div>
            <div class="col-md-4">
                <label class="form-label fw-semibold">Production Line *</label>
                <asp:TextBox ID="txtProductionLine" runat="server" CssClass="form-control" placeholder="e.g. Line A" />
            </div>
            <div class="col-md-4">
                <label class="form-label fw-semibold">Status</label>
                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                    <asp:ListItem Value="Online" Text="Online" />
                    <asp:ListItem Value="Maintenance" Text="Maintenance" />
                    <asp:ListItem Value="Stopped" Text="Stopped" />
                    <asp:ListItem Value="Offline" Text="Offline" />
                </asp:DropDownList>
            </div>
            <div class="col-md-4">
                <label class="form-label fw-semibold">Brand</label>
                <asp:TextBox ID="txtBrand" runat="server" CssClass="form-control" />
            </div>
            <div class="col-md-4">
                <label class="form-label fw-semibold">Model</label>
                <asp:TextBox ID="txtModel" runat="server" CssClass="form-control" />
            </div>
            <div class="col-md-4">
                <label class="form-label fw-semibold">Area</label>
                <asp:TextBox ID="txtArea" runat="server" CssClass="form-control" placeholder="e.g. Bay 2" />
            </div>
        </div>
        <div class="mt-4">
            <asp:Button ID="btnSaveMachine" runat="server" Text="Save Machine" CssClass="btn btn-primary px-4" OnClick="btnSaveMachine_Click" />
        </div>
    </div>
</asp:Content>
