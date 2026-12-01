<%@ Page Title="Quality Inspection" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="QualityInspection.aspx.cs" Inherits="factorymanagment.Machines.QualityInspection" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header with Breadcrumbs, Search & Admin Profile -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold text-dark">Quality Inspection</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Home &gt; Machines &gt; Quality Inspection</div>
        </div>
        <div class="d-flex align-items-center gap-3">
            <div class="input-group" style="width: 250px;">
                <input type="text" class="form-control bg-white border" placeholder="Search anything....." aria-label="Search" style="border-radius: 20px 0 0 20px; border-right: none;" />
                <span class="input-group-text bg-white border" style="border-radius: 0 20px 20px 0; border-left: none;">
                    <i class="bi bi-search text-muted"></i>
                </span>
            </div>
            <div class="d-flex align-items-center bg-white px-3 py-2 rounded-pill shadow-sm border">
                <div class="bg-primary bg-opacity-10 text-primary rounded-circle d-flex justify-content-center align-items-center me-2" style="width: 30px; height: 30px;">
                    <i class="bi bi-person-fill"></i>
                </div>
                <span class="fw-semibold text-dark" style="font-size: 0.9rem;">Admin <i class="bi bi-chevron-down ms-1" style="font-size: 0.7rem;"></i></span>
            </div>
        </div>
    </div>

    <!-- 4 Top Cards matching Screenshot 2026-10-05 002241.png -->
    <div class="row mb-4 g-3 row-cols-1 row-cols-md-4">
        <!-- 128 Total Inspection -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #dbeafe; color: #2563eb; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-card-checklist"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold text-dark">128</h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Total Inspection</div>
                </div>
            </div>
        </div>
        <!-- 112 Passed -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #dcfce7; color: #16a34a; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-box-seam"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold text-success">112</h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Passed</div>
                </div>
            </div>
        </div>
        <!-- 10 Pending -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #fef3c7; color: #d97706; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-exclamation-triangle"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold text-warning">10</h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Pending</div>
                </div>
            </div>
        </div>
        <!-- 6 Failed -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #fee2e2; color: #ef4444; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-x-circle-fill"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold text-danger">6</h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Failed</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Main Grid: Left Inspection List (8 cols) & Right Inspection Report Card (4 cols) -->
    <div class="row g-4 mb-4">
        <!-- Left: Search, Filter Tabs & List -->
        <div class="col-lg-8">
            <div class="card border-0 shadow-sm rounded-4 p-4 bg-white h-100">
                <!-- Search bar & Filter icon -->
                <div class="d-flex align-items-center gap-2 mb-3">
                    <div class="input-group bg-light rounded-3 px-2 py-1 flex-grow-1 border">
                        <span class="input-group-text bg-transparent border-0 text-muted ps-1">
                            <i class="bi bi-search"></i>
                        </span>
                        <input type="text" class="form-control border-0 shadow-none bg-transparent" placeholder="Search batch or project..." style="font-size: 0.88rem;" />
                    </div>
                    <button type="button" class="btn btn-white bg-white border shadow-sm rounded-3 px-3 py-2 text-muted" title="Filter">
                        <i class="bi bi-sliders"></i>
                    </button>
                </div>

                <!-- Filter Pill Buttons -->
                <div class="d-flex gap-2 mb-4 flex-wrap">
                    <button type="button" class="btn btn-primary px-3 py-1 rounded-3 fw-medium" style="font-size: 0.82rem; background-color: #2563eb;">All</button>
                    <button type="button" class="btn btn-white bg-white border px-3 py-1 rounded-3 fw-medium text-secondary" style="font-size: 0.82rem;">Passed</button>
                    <button type="button" class="btn btn-white bg-white border px-3 py-1 rounded-3 fw-medium text-secondary" style="font-size: 0.82rem;">Failed</button>
                    <button type="button" class="btn btn-white bg-white border px-3 py-1 rounded-3 fw-medium text-secondary" style="font-size: 0.82rem;">Pending</button>
                    <button type="button" class="btn btn-white bg-white border px-3 py-1 rounded-3 fw-medium text-secondary" style="font-size: 0.82rem;">Today's</button>
                    <button type="button" class="btn btn-white bg-white border px-3 py-1 rounded-3 fw-medium text-secondary" style="font-size: 0.82rem;">This Week</button>
                </div>

                <!-- Inspection Cards List -->
                <div class="d-flex flex-column gap-3 mb-4">
                    <!-- Item 1: Steel Gear (Passed) -->
                    <div class="p-3 border rounded-3 d-flex justify-content-between align-items-center" style="border-color: #e2e8f0;">
                        <div class="d-flex align-items-center gap-3">
                            <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 48px; height: 48px; background-color: #dcfce7; color: #16a34a; font-size: 1.5rem;">
                                <i class="bi bi-gear-fill"></i>
                            </div>
                            <div>
                                <div class="text-primary fw-semibold" style="font-size: 0.75rem;">INS-001</div>
                                <h6 class="fw-bold mb-1 text-dark">Steel Gear</h6>
                                <div class="d-flex gap-4 text-muted" style="font-size: 0.78rem;">
                                    <span>Batch Number: <b class="text-dark">BAT - 2058</b></span>
                                    <span>Inspector: <b class="text-dark">ABC</b></span>
                                    <span>Checklist: <b class="text-dark">Completed</b></span>
                                </div>
                            </div>
                        </div>
                        <div class="d-flex align-items-center gap-2">
                            <span class="badge rounded-pill fw-medium px-3 py-1" style="background-color: #dcfce7; color: #16a34a;">Pass</span>
                            <i class="bi bi-chevron-right text-muted"></i>
                        </div>
                    </div>

                    <!-- Item 2: Bearing Housing (Failed) -->
                    <div class="p-3 border rounded-3 d-flex justify-content-between align-items-center" style="border-color: #e2e8f0;">
                        <div class="d-flex align-items-center gap-3">
                            <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 48px; height: 48px; background-color: #dcfce7; color: #16a34a; font-size: 1.5rem;">
                                <i class="bi bi-bullseye"></i>
                            </div>
                            <div>
                                <div class="text-primary fw-semibold" style="font-size: 0.75rem;">INS-002</div>
                                <h6 class="fw-bold mb-1 text-dark">Bearing Housing</h6>
                                <div class="d-flex gap-4 text-muted" style="font-size: 0.78rem;">
                                    <span>Batch Number: <b class="text-dark">BAT - 2059</b></span>
                                    <span>Inspector: <b class="text-dark">XYZ</b></span>
                                    <span>Checklist: <b class="text-danger">Failed</b></span>
                                </div>
                            </div>
                        </div>
                        <div class="d-flex align-items-center gap-2">
                            <span class="badge rounded-pill fw-medium px-3 py-1" style="background-color: #fee2e2; color: #ef4444;">Fail</span>
                            <i class="bi bi-chevron-right text-muted"></i>
                        </div>
                    </div>

                    <!-- Item 3: Aluminium Bracket (Pending) -->
                    <div class="p-3 border rounded-3 d-flex justify-content-between align-items-center" style="border-color: #e2e8f0;">
                        <div class="d-flex align-items-center gap-3">
                            <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 48px; height: 48px; background-color: #dcfce7; color: #16a34a; font-size: 1.5rem;">
                                <i class="bi bi-braces"></i>
                            </div>
                            <div>
                                <div class="text-primary fw-semibold" style="font-size: 0.75rem;">INS-003</div>
                                <h6 class="fw-bold mb-1 text-dark">Aluminium Bracket</h6>
                                <div class="d-flex gap-4 text-muted" style="font-size: 0.78rem;">
                                    <span>Batch Number: <b class="text-dark">BAT - 2063</b></span>
                                    <span>Inspector: <b class="text-dark">ABC</b></span>
                                    <span>Checklist: <b class="text-warning">Pending</b></span>
                                </div>
                            </div>
                        </div>
                        <div class="d-flex align-items-center gap-2">
                            <span class="badge rounded-pill fw-medium px-3 py-1" style="background-color: #fef3c7; color: #d97706;">Pending</span>
                            <i class="bi bi-chevron-right text-muted"></i>
                        </div>
                    </div>
                </div>

                <!-- Inspection Report Button -->
                <div class="mt-auto">
                    <button type="button" class="btn btn-outline-primary w-100 py-2 rounded-3 fw-bold" style="border-color: #bfdbfe; background-color: #eff6ff; color: #2563eb;">
                        Inspection Report
                    </button>
                </div>
            </div>
        </div>

        <!-- Right: INSPECTION REPORT CARD -->
        <div class="col-lg-4 d-flex flex-column justify-content-between">
            <div class="card border-0 shadow-sm rounded-4 p-4 bg-white mb-3">
                <h6 class="fw-bold mb-4 text-dark" style="letter-spacing: 0.5px;">INSPECTION REPORT CARD</h6>
                <div class="d-flex justify-content-between mb-3" style="font-size: 0.85rem;">
                    <span class="text-muted">Batch No : <b class="text-dark">BAT - 2058</b></span>
                    <span class="text-muted">Inspection Score : <b class="text-dark">96 %</b></span>
                </div>
                <div class="mb-3" style="font-size: 0.85rem;">
                    <span class="text-muted">Defects : <b class="text-dark">2 Minor</b></span>
                </div>
                <div class="mb-4" style="font-size: 0.85rem;">
                    <span class="text-muted">Quality Ratings : <b class="text-success">Excellent</b></span>
                </div>
                <div class="pt-3 border-top">
                    <div class="fw-bold text-dark mb-1" style="font-size: 0.88rem;">Defect Notes :</div>
                    <div class="text-muted" style="font-size: 0.82rem;">Surface Crack Found</div>
                </div>
            </div>

            <!-- Back to Machine Button -->
            <a href="~/Machines/Default.aspx" runat="server" class="btn btn-primary py-3 rounded-4 fw-bold fs-6 d-flex justify-content-center align-items-center gap-2 shadow-sm" style="background-color: #2563eb; border-color: #2563eb;">
                <i class="bi bi-arrow-left fs-5"></i> Back to Machine
            </a>
        </div>
    </div>
</asp:Content>
