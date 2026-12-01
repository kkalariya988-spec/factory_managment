<%@ Page Title="Add Material" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Add.aspx.cs" Inherits="factorymanagment.Materials.Add" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">Add Material</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Register a new raw material or consumable</div>
        </div>
        <a href="~/Materials/Default.aspx" runat="server" class="btn btn-outline-secondary rounded-3">Back to Materials</a>
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-danger mb-3">
        <asp:Label ID="lblAlert" runat="server" />
    </asp:Panel>

    <div class="card border-0 shadow-sm rounded-4 p-4">
        <div class="row g-3">
            <div class="col-md-4">
                <label class="form-label fw-semibold">Item Code *</label>
                <asp:TextBox ID="txtItemCode" runat="server" CssClass="form-control" placeholder="e.g. AL-6061" />
            </div>
            <div class="col-md-4">
                <label class="form-label fw-semibold">Material Name *</label>
                <asp:TextBox ID="txtMaterialName" runat="server" CssClass="form-control" placeholder="e.g. Aluminum 6061 Rod" />
            </div>
            <div class="col-md-4">
                <label class="form-label fw-semibold">Category</label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select">
                    <asp:ListItem Value="Raw Material" Text="Raw Material" />
                    <asp:ListItem Value="Spare Parts" Text="Spare Parts" />
                    <asp:ListItem Value="Consumables" Text="Consumables" />
                    <asp:ListItem Value="Finished Goods" Text="Finished Goods" />
                </asp:DropDownList>
            </div>
            <div class="col-md-3">
                <label class="form-label fw-semibold">Current Stock *</label>
                <asp:TextBox ID="txtCurrentStock" runat="server" CssClass="form-control" TextMode="Number" Text="0" />
            </div>
            <div class="col-md-3">
                <label class="form-label fw-semibold">Minimum Stock *</label>
                <asp:TextBox ID="txtMinStock" runat="server" CssClass="form-control" TextMode="Number" Text="10" />
            </div>
            <div class="col-md-3">
                <label class="form-label fw-semibold">Reorder Level *</label>
                <asp:TextBox ID="txtReorderLevel" runat="server" CssClass="form-control" TextMode="Number" Text="25" />
            </div>
            <div class="col-md-3">
                <label class="form-label fw-semibold">Unit of Measure</label>
                <asp:DropDownList ID="ddlUnit" runat="server" CssClass="form-select">
                    <asp:ListItem Value="Nos" Text="Nos" />
                    <asp:ListItem Value="Kg" Text="Kg" />
                    <asp:ListItem Value="Meters" Text="Meters" />
                    <asp:ListItem Value="Liters" Text="Liters" />
                </asp:DropDownList>
            </div>
            <div class="col-md-4">
                <label class="form-label fw-semibold">Unit Price ($) *</label>
                <asp:TextBox ID="txtUnitPrice" runat="server" CssClass="form-control" Text="0.00" />
            </div>
        </div>
        <div class="mt-4">
            <asp:Button ID="btnSaveMaterial" runat="server" Text="Save Material" CssClass="btn btn-primary px-4" OnClick="btnSaveMaterial_Click" />
        </div>
    </div>
</asp:Content>
