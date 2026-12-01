<%@ Page Title="Add Material" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Add.aspx.cs" Inherits="factorymanagment.Materials.Add" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header with Back Button -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div class="d-flex align-items-center gap-3">
            <a href="~/Materials" runat="server" class="btn btn-light bg-white border shadow-sm rounded-circle p-2 text-dark d-flex align-items-center justify-content-center" style="width: 40px; height: 40px;">
                <i class="bi bi-chevron-left fs-5"></i>
            </a>
            <div>
                <h4 class="mb-0 fw-bold text-dark">Add new material</h4>
                <div class="text-muted" style="font-size: 0.85rem;">Enter material details</div>
            </div>
        </div>
        <div class="d-flex align-items-center bg-white px-3 py-2 rounded-pill shadow-sm border">
            <div class="bg-primary bg-opacity-10 text-primary rounded-circle d-flex justify-content-center align-items-center me-2" style="width: 30px; height: 30px;">
                <i class="bi bi-person-fill"></i>
            </div>
            <span class="fw-semibold text-dark" style="font-size: 0.9rem;">Admin <i class="bi bi-chevron-down ms-1" style="font-size: 0.7rem;"></i></span>
        </div>
    </div>

    <!-- Main Card -->
    <div class="card border-0 shadow-sm rounded-4 p-4 bg-white mb-4">
        <!-- Section 1: Material Information -->
        <div class="d-flex align-items-center gap-2 mb-3">
            <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 32px; height: 32px; background-color: #dbeafe; color: #2563eb;">
                <i class="bi bi-box"></i>
            </div>
            <h6 class="fw-bold mb-0 text-dark">Material Information</h6>
        </div>

        <div class="row g-3 mb-3">
            <div class="col-md-6">
                <div class="input-group">
                    <input type="text" class="form-control" placeholder="Material name" style="border-radius: 8px 0 0 8px;" />
                    <span class="input-group-text bg-white text-muted" style="border-radius: 0 8px 8px 0;"><i class="bi bi-tag"></i></span>
                </div>
            </div>
            <div class="col-md-6">
                <div class="input-group">
                    <input type="text" class="form-control" placeholder="Material ID" style="border-radius: 8px 0 0 8px;" />
                    <span class="input-group-text bg-white text-muted" style="border-radius: 0 8px 8px 0;"><i class="bi bi-hash"></i></span>
                </div>
            </div>
        </div>

        <div class="row g-3 mb-3">
            <div class="col-md-6">
                <div class="input-group">
                    <input type="text" class="form-control" placeholder="Category" style="border-radius: 8px 0 0 8px;" />
                    <span class="input-group-text bg-white text-muted" style="border-radius: 0 8px 8px 0;"><i class="bi bi-grid-fill"></i></span>
                </div>
            </div>
            <div class="col-md-6">
                <div class="input-group">
                    <input type="text" class="form-control" placeholder="Unit (Kg, Nos, Meter...)" style="border-radius: 8px 0 0 8px;" />
                    <span class="input-group-text bg-white text-muted" style="border-radius: 0 8px 8px 0;"><i class="bi bi-rulers"></i></span>
                </div>
            </div>
        </div>

        <!-- Section 2: Stock & Location -->
        <div class="d-flex align-items-center gap-2 mb-3 mt-2">
            <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 32px; height: 32px; background-color: #dbeafe; color: #2563eb;">
                <i class="bi bi-graph-up"></i>
            </div>
            <h6 class="fw-bold mb-0 text-dark">Stock & Location</h6>
        </div>

        <div class="row g-3 mb-3">
            <div class="col-md-6">
                <div class="input-group">
                    <input type="number" class="form-control" placeholder="Current stock" style="border-radius: 8px 0 0 8px;" />
                    <span class="input-group-text bg-white text-muted" style="border-radius: 0 8px 8px 0;"><i class="bi bi-box-seam"></i></span>
                </div>
            </div>
            <div class="col-md-6">
                <div class="input-group">
                    <input type="number" class="form-control" placeholder="Minimum level" style="border-radius: 8px 0 0 8px;" />
                    <span class="input-group-text bg-white text-muted" style="border-radius: 0 8px 8px 0;"><i class="bi bi-exclamation-triangle"></i></span>
                </div>
            </div>
        </div>

        <div class="row g-3 mb-4">
            <div class="col-md-12">
                <div class="input-group">
                    <input type="text" class="form-control" placeholder="Location (e.g. Store - A1)" style="border-radius: 8px 0 0 8px;" />
                    <span class="input-group-text bg-white text-muted" style="border-radius: 0 8px 8px 0;"><i class="bi bi-geo-alt"></i></span>
                </div>
            </div>
        </div>

        <!-- Section 3: Notes (Optional) -->
        <div class="d-flex align-items-center gap-2 mb-3 mt-2">
            <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 32px; height: 32px; background-color: #dbeafe; color: #2563eb;">
                <i class="bi bi-journal-text"></i>
            </div>
            <h6 class="fw-bold mb-0 text-dark">Notes (Optional)</h6>
        </div>

        <div class="mb-4">
            <textarea class="form-control" rows="4" placeholder="Enter any notes....." style="border-radius: 8px;"></textarea>
        </div>

        <!-- Action Button -->
        <div class="d-grid mt-4">
            <button type="submit" class="btn btn-primary py-3 rounded-3 fw-bold fs-6 shadow-sm d-flex justify-content-center align-items-center gap-2" style="background-color: #4379FF; border-color: #4379FF;">
                <i class="bi bi-plus-lg fs-5"></i> Add Material
            </button>
        </div>
    </div>
</asp:Content>
