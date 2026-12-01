<%@ Page Title="Add Machine" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AddMachine.aspx.cs" Inherits="factorymanagment.Machines.AddMachine" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header with Back Arrow, Title, Subtitle & Admin profile -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div class="d-flex align-items-center gap-3">
            <a href="Default.aspx" class="text-dark fs-3 text-decoration-none">
                <i class="bi bi-chevron-left"></i>
            </a>
            <div>
                <h4 class="mb-0 fw-bold text-dark">Add new machine</h4>
                <div class="text-muted" style="font-size: 0.85rem;">Enter machine details</div>
            </div>
        </div>
        <div class="d-flex align-items-center bg-white px-3 py-2 rounded-pill shadow-sm border">
            <div class="bg-primary bg-opacity-10 text-primary rounded-circle d-flex justify-content-center align-items-center me-2" style="width: 30px; height: 30px;">
                <i class="bi bi-person-fill"></i>
            </div>
            <span class="fw-semibold text-dark" style="font-size: 0.9rem;">Admin <i class="bi bi-chevron-down ms-1" style="font-size: 0.7rem;"></i></span>
        </div>
    </div>

    <!-- Main Card matching Screenshot 2026-10-05 002220.png -->
    <div class="card border-0 shadow-sm rounded-4 p-4 bg-white mb-4">
        <!-- Section 1: Machine Information -->
        <div class="d-flex align-items-center gap-2 mb-3">
            <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 32px; height: 32px; background-color: #dbeafe; color: #2563eb;">
                <i class="bi bi-cpu"></i>
            </div>
            <h6 class="fw-bold mb-0 text-dark">Machine Information</h6>
        </div>

        <div class="row g-3 mb-3">
            <div class="col-md-6">
                <div class="input-group">
                    <input type="text" class="form-control" placeholder="Machine name" style="border-radius: 8px 0 0 8px;" />
                    <span class="input-group-text bg-white text-muted" style="border-radius: 0 8px 8px 0;"><i class="bi bi-calendar3"></i></span>
                </div>
            </div>
            <div class="col-md-6">
                <div class="input-group">
                    <input type="text" class="form-control" placeholder="Machine Model" style="border-radius: 8px 0 0 8px;" />
                    <span class="input-group-text bg-white text-muted" style="border-radius: 0 8px 8px 0;"><i class="bi bi-box"></i></span>
                </div>
            </div>
        </div>

        <div class="row g-3 mb-3">
            <div class="col-md-6">
                <div class="input-group">
                    <input type="text" class="form-control" placeholder="Machine Type" style="border-radius: 8px 0 0 8px;" />
                    <span class="input-group-text bg-white text-muted" style="border-radius: 0 8px 8px 0;"><i class="bi bi-grid-fill"></i></span>
                </div>
            </div>
            <div class="col-md-6">
                <div class="input-group">
                    <input type="text" class="form-control" placeholder="Brand" style="border-radius: 8px 0 0 8px;" />
                    <span class="input-group-text bg-white text-muted" style="border-radius: 0 8px 8px 0;"><i class="bi bi-buildings"></i></span>
                </div>
            </div>
        </div>

        <div class="row g-3 mb-4">
            <div class="col-md-6">
                <label class="form-label text-dark fw-semibold" style="font-size: 0.85rem;">Purchase Date :</label>
                <div class="input-group">
                    <input type="text" class="form-control" placeholder="DD/MM/YYYY" style="border-radius: 8px 0 0 8px;" />
                    <span class="input-group-text bg-white text-muted" style="border-radius: 0 8px 8px 0;"><i class="bi bi-calendar-event"></i></span>
                </div>
            </div>
            <div class="col-md-6">
                <label class="form-label text-dark fw-semibold" style="font-size: 0.85rem;">Warranty period :</label>
                <div class="input-group">
                    <input type="text" class="form-control" placeholder="e.g. 12 months" style="border-radius: 8px 0 0 8px;" />
                    <span class="input-group-text bg-white text-muted" style="border-radius: 0 8px 8px 0;"><i class="bi bi-calendar-check"></i></span>
                </div>
            </div>
        </div>

        <!-- Section 2: Location -->
        <div class="d-flex align-items-center gap-2 mb-3 mt-2">
            <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 32px; height: 32px; background-color: #dbeafe; color: #2563eb;">
                <i class="bi bi-geo-alt"></i>
            </div>
            <h6 class="fw-bold mb-0 text-dark">Location</h6>
        </div>

        <div class="row g-3 mb-4">
            <div class="col-md-6">
                <div class="input-group">
                    <input type="text" class="form-control" placeholder="Production Line / Unit" style="border-radius: 8px 0 0 8px;" />
                    <span class="input-group-text bg-white text-muted" style="border-radius: 0 8px 8px 0;"><i class="bi bi-crosshair"></i></span>
                </div>
            </div>
            <div class="col-md-6">
                <div class="input-group">
                    <input type="text" class="form-control" placeholder="Area" style="border-radius: 8px 0 0 8px;" />
                    <span class="input-group-text bg-white text-muted" style="border-radius: 0 8px 8px 0;"><i class="bi bi-pin-map"></i></span>
                </div>
            </div>
        </div>

        <!-- Section 3: Notes (Optional) -->
        <div class="d-flex align-items-center gap-2 mb-3 mt-2">
            <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 32px; height: 32px; background-color: #dbeafe; color: #2563eb;">
                <i class="bi bi-journal-text"></i>
            </div>
            <h6 class="fw-bold mb-0 text-dark">Notes (Optional )</h6>
        </div>

        <div class="mb-4">
            <textarea class="form-control" rows="4" placeholder="Enter any notes....." style="border-radius: 8px;"></textarea>
        </div>

        <!-- Action Button -->
        <div class="d-grid mt-4">
            <button type="submit" class="btn btn-primary py-3 rounded-3 fw-bold fs-6 shadow-sm d-flex justify-content-center align-items-center gap-2" style="background-color: #2563eb; border-color: #2563eb;">
                <i class="bi bi-plus-lg fs-5"></i> Add Machine
            </button>
        </div>
    </div>
</asp:Content>
