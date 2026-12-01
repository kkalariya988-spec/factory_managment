<%@ Page Title="Dispatch Tracking" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DispatchTracking.aspx.cs" Inherits="factorymanagment.Machines.DispatchTracking" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header with Breadcrumbs, Search & Admin Profile -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold text-dark">Dispatch Tracking</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Track deliveries and dispatch status</div>
        </div>
        <div class="d-flex align-items-center gap-3">
            <div class="input-group" style="width: 250px;">
                <input type="text" class="form-control bg-white border" placeholder="Search here....." aria-label="Search" style="border-radius: 20px 0 0 20px; border-right: none;" />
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

    <!-- 4 Top Cards matching Screenshot 2026-10-05 002305.png -->
    <div class="row mb-4 g-3 row-cols-1 row-cols-md-4">
        <!-- 156 Total Dispatches -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #dbeafe; color: #2563eb; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-truck"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold text-dark">156</h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Total Dispatches</div>
                </div>
            </div>
        </div>
        <!-- 132 Delivered -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #dcfce7; color: #16a34a; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-check2-circle"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold text-success">132</h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Delivered</div>
                </div>
            </div>
        </div>
        <!-- 18 In Transit -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #fef3c7; color: #d97706; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-truck-front"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold text-warning">18</h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">In Transit</div>
                </div>
            </div>
        </div>
        <!-- 6 Pending -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #fee2e2; color: #ef4444; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-clock-history"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold text-danger">6</h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Pending</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Main Grid: Left Dispatched List (8 cols) & Right Tracking Timeline + Completed Order Card (4 cols) -->
    <div class="row g-4 mb-4">
        <!-- Left: Dispatched List -->
        <div class="col-lg-8">
            <div class="card border-0 shadow-sm rounded-4 p-4 bg-white h-100">
                <!-- Search and Filter icon -->
                <div class="d-flex align-items-center gap-2 mb-3">
                    <div class="input-group bg-light rounded-3 px-2 py-1 flex-grow-1 border">
                        <span class="input-group-text bg-transparent border-0 text-muted ps-1">
                            <i class="bi bi-search"></i>
                        </span>
                        <input type="text" class="form-control border-0 shadow-none bg-transparent" placeholder="Search Dispatch ID , Customer , Vehicle" style="font-size: 0.88rem;" />
                    </div>
                    <button type="button" class="btn btn-white bg-white border shadow-sm rounded-3 px-3 py-2 text-muted" title="Filter">
                        <i class="bi bi-sliders"></i>
                    </button>
                </div>

                <!-- Filter Pill Buttons -->
                <div class="d-flex gap-2 mb-4 flex-wrap">
                    <button type="button" class="btn btn-primary px-3 py-1 rounded-3 fw-medium" style="font-size: 0.82rem; background-color: #2563eb;">All</button>
                    <button type="button" class="btn btn-white bg-white border px-3 py-1 rounded-3 fw-medium text-secondary" style="font-size: 0.82rem;">Pending</button>
                    <button type="button" class="btn btn-white bg-white border px-3 py-1 rounded-3 fw-medium text-secondary" style="font-size: 0.82rem;">In Transit</button>
                    <button type="button" class="btn btn-white bg-white border px-3 py-1 rounded-3 fw-medium text-secondary" style="font-size: 0.82rem;">Delivered</button>
                    <button type="button" class="btn btn-white bg-white border px-3 py-1 rounded-3 fw-medium text-secondary" style="font-size: 0.82rem;">Today</button>
                    <button type="button" class="btn btn-white bg-white border px-3 py-1 rounded-3 fw-medium text-secondary" style="font-size: 0.82rem;">This Week</button>
                    <button type="button" class="btn btn-white bg-white border px-3 py-1 rounded-3 fw-medium text-secondary" style="font-size: 0.82rem;">This Month</button>
                </div>

                <h5 class="fw-bold mb-3 text-dark">Dispatched List</h5>
                
                <div class="d-flex flex-column gap-3 mb-4">
                    <!-- Item 1: ABC Industry (Delivered) -->
                    <div class="p-3 border rounded-3 d-flex justify-content-between align-items-center" style="border-color: #e2e8f0;">
                        <div class="d-flex align-items-center gap-3">
                            <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 48px; height: 48px; background-color: #dcfce7; color: #16a34a; font-size: 1.5rem;">
                                <i class="bi bi-gear-fill"></i>
                            </div>
                            <div>
                                <div class="text-primary fw-semibold" style="font-size: 0.75rem;">DP - 1001</div>
                                <h6 class="fw-bold mb-1 text-dark">ABC Industry</h6>
                                <div class="d-flex gap-4 text-muted" style="font-size: 0.78rem;">
                                    <span>Dispatch ID: <b class="text-dark">Customer</b></span>
                                    <span>Vehicle Number: <b class="text-dark">GJ15 AB1234</b></span>
                                    <span>Delivery Date: <b class="text-dark">12 July 2026</b></span>
                                </div>
                            </div>
                        </div>
                        <div class="d-flex align-items-center gap-2">
                            <span class="badge rounded-pill fw-medium px-3 py-1" style="background-color: #dcfce7; color: #16a34a;">Delivered</span>
                            <i class="bi bi-chevron-right text-muted"></i>
                        </div>
                    </div>

                    <!-- Item 2: XYZ Manufacturing (In Transit) -->
                    <div class="p-3 border rounded-3 d-flex justify-content-between align-items-center" style="border-color: #e2e8f0;">
                        <div class="d-flex align-items-center gap-3">
                            <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 48px; height: 48px; background-color: #dcfce7; color: #16a34a; font-size: 1.5rem;">
                                <i class="bi bi-bullseye"></i>
                            </div>
                            <div>
                                <div class="text-primary fw-semibold" style="font-size: 0.75rem;">DP - 1002</div>
                                <h6 class="fw-bold mb-1 text-dark">XYZ Manufacturing</h6>
                                <div class="d-flex gap-4 text-muted" style="font-size: 0.78rem;">
                                    <span>Dispatch ID: <b class="text-dark">Customer</b></span>
                                    <span>Vehicle Number: <b class="text-dark">MH12 QW5678</b></span>
                                    <span>Delivery Date: <b class="text-dark">11 July 2026</b></span>
                                </div>
                            </div>
                        </div>
                        <div class="d-flex align-items-center gap-2">
                            <span class="badge rounded-pill fw-medium px-3 py-1" style="background-color: #dbeafe; color: #2563eb;">In Transit</span>
                            <i class="bi bi-chevron-right text-muted"></i>
                        </div>
                    </div>

                    <!-- Item 3: Prime Polyplastics (Pending) -->
                    <div class="p-3 border rounded-3 d-flex justify-content-between align-items-center" style="border-color: #e2e8f0;">
                        <div class="d-flex align-items-center gap-3">
                            <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 48px; height: 48px; background-color: #dcfce7; color: #16a34a; font-size: 1.5rem;">
                                <i class="bi bi-braces"></i>
                            </div>
                            <div>
                                <div class="text-primary fw-semibold" style="font-size: 0.75rem;">DP - 1003</div>
                                <h6 class="fw-bold mb-1 text-dark">Prime Polyplastics</h6>
                                <div class="d-flex gap-4 text-muted" style="font-size: 0.78rem;">
                                    <span>Dispatch ID: <b class="text-dark">Customer</b></span>
                                    <span>Vehicle Number: <b class="text-dark">GJ14 OP9012</b></span>
                                    <span>Delivery Date: <b class="text-dark">13 July 2026</b></span>
                                </div>
                            </div>
                        </div>
                        <div class="d-flex align-items-center gap-2">
                            <span class="badge rounded-pill fw-medium px-3 py-1" style="background-color: #fef3c7; color: #d97706;">Pending</span>
                            <i class="bi bi-chevron-right text-muted"></i>
                        </div>
                    </div>
                </div>

                <!-- Pagination -->
                <div class="d-flex justify-content-between align-items-center mt-auto pt-3 border-top">
                    <span class="text-muted" style="font-size: 0.8rem;">Showing 1 to 4 of 56 machines</span>
                    <nav aria-label="Page navigation">
                        <ul class="pagination pagination-sm mb-0">
                            <li class="page-item disabled"><a class="page-link" href="#"><i class="bi bi-chevron-left"></i></a></li>
                            <li class="page-item active"><a class="page-link" href="#">1</a></li>
                            <li class="page-item"><a class="page-link" href="#">2</a></li>
                            <li class="page-item disabled"><span class="page-link">...</span></li>
                            <li class="page-item"><a class="page-link" href="#">14</a></li>
                            <li class="page-item"><a class="page-link" href="#"><i class="bi bi-chevron-right"></i></a></li>
                        </ul>
                    </nav>
                </div>
            </div>
        </div>

        <!-- Right Side: Tracking Timeline & Completed Order Card -->
        <div class="col-lg-4 d-flex flex-column gap-3">
            <!-- Tracking Timeline -->
            <div class="card border-0 shadow-sm rounded-4 p-4 bg-white">
                <h6 class="fw-bold mb-3 text-dark">Tracking TimeLine</h6>
                <div class="d-flex flex-column gap-3 position-relative ps-3" style="border-left: 2px solid #e2e8f0; margin-left: 10px;">
                    <!-- Step 1 -->
                    <div class="position-relative">
                        <span class="position-absolute rounded-circle bg-dark" style="width: 10px; height: 10px; left: -21px; top: 4px;"></span>
                        <div class="fw-bold text-dark" style="font-size: 0.85rem;">Order Confirmed <i class="bi bi-check-circle-fill text-dark ms-1"></i></div>
                        <small class="text-muted" style="font-size: 0.72rem;">10 July 2026 , 09:30AM</small>
                    </div>
                    <!-- Step 2 -->
                    <div class="position-relative">
                        <span class="position-absolute rounded-circle bg-dark" style="width: 10px; height: 10px; left: -21px; top: 4px;"></span>
                        <div class="fw-bold text-dark" style="font-size: 0.85rem;">Packed <i class="bi bi-check-circle-fill text-dark ms-1"></i></div>
                        <small class="text-muted" style="font-size: 0.72rem;">10 July 2026 , 11:15AM</small>
                    </div>
                    <!-- Step 3 -->
                    <div class="position-relative">
                        <span class="position-absolute rounded-circle bg-dark" style="width: 10px; height: 10px; left: -21px; top: 4px;"></span>
                        <div class="fw-bold text-dark" style="font-size: 0.85rem;">Dispatched <i class="bi bi-check-circle-fill text-dark ms-1"></i></div>
                        <small class="text-muted" style="font-size: 0.72rem;">10 July 2026 , 02 : 45 PM</small>
                    </div>
                    <!-- Step 4 -->
                    <div class="position-relative">
                        <span class="position-absolute rounded-circle bg-primary" style="width: 10px; height: 10px; left: -21px; top: 4px;"></span>
                        <div class="fw-bold text-primary" style="font-size: 0.85rem;">In Transit</div>
                        <small class="text-muted" style="font-size: 0.72rem;">10 July 2026 , 08 : 20 AM</small>
                    </div>
                    <!-- Step 5 -->
                    <div class="position-relative">
                        <span class="position-absolute rounded-circle border border-2 border-secondary bg-white" style="width: 10px; height: 10px; left: -21px; top: 4px;"></span>
                        <div class="fw-semibold text-secondary" style="font-size: 0.85rem;">Delivered</div>
                    </div>
                </div>
            </div>

            <!-- Completed Order Card -->
            <div class="card border-0 shadow-sm rounded-4 p-4 bg-white">
                <h6 class="fw-bold mb-3 text-dark">Completed Order Card</h6>
                <div class="d-flex align-items-center gap-3">
                    <div class="position-relative d-flex justify-content-center align-items-center flex-shrink-0" style="width: 90px; height: 90px; border-radius: 50%; background: conic-gradient(#1e293b 0% 75%, #e2e8f0 75% 100%);">
                        <div class="bg-white rounded-circle d-flex justify-content-center align-items-center fw-bold text-dark" style="width: 66px; height: 66px; font-size: 1.1rem;">
                            75%
                        </div>
                    </div>
                    <div>
                        <div class="text-muted" style="font-size: 0.78rem;">Completed Today</div>
                        <div class="text-muted" style="font-size: 0.75rem;">15 Orders</div>
                        <div class="fw-bold text-dark" style="font-size: 0.9rem;">₹ 6,75,000</div>
                        <div class="text-muted" style="font-size: 0.75rem;">96 Deliveries</div>
                        <div class="text-muted" style="font-size: 0.75rem;">On-time Delivery <b class="text-dark">75%</b></div>
                    </div>
                </div>
            </div>

            <!-- Back to Machine Button -->
            <a href="~/Machines/Default.aspx" runat="server" class="btn btn-primary py-3 rounded-4 fw-bold fs-6 d-flex justify-content-center align-items-center gap-2 shadow-sm" style="background-color: #2563eb; border-color: #2563eb;">
                <i class="bi bi-arrow-left fs-5"></i> Back to Machine
            </a>
        </div>
    </div>
</asp:Content>
