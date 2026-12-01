<%@ Page Title="Machines" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="factorymanagment.Machines.Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header with Breadcrumb / Title & User Profile -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold text-dark">Machines</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Home &gt; Machines</div>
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

    <!-- 4 Top Metric Cards matching Screenshot 2026-10-05 002210.png -->
    <div class="row mb-4 g-3 row-cols-1 row-cols-md-4">
        <!-- Total Machines -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #dbeafe; color: #2563eb; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-cpu"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.75rem;">Total Machines</div>
                    <h3 class="mb-0 fw-bold text-dark">56</h3>
                    <small class="text-muted" style="font-size: 0.75rem;">All Registered</small>
                </div>
            </div>
        </div>
        <!-- Online -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #dcfce7; color: #16a34a; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-activity"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.75rem;">Online</div>
                    <h3 class="mb-0 fw-bold text-success">42</h3>
                    <small class="text-muted" style="font-size: 0.75rem;">75.0% of total</small>
                </div>
            </div>
        </div>
        <!-- Under Maintenance -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #f3e8ff; color: #9333ea; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-tools"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.75rem;">Under Maintenance</div>
                    <h3 class="mb-0 fw-bold" style="color: #9333ea;">4</h3>
                    <small class="text-muted" style="font-size: 0.75rem;">7.1 % of total</small>
                </div>
            </div>
        </div>
        <!-- Stopped -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #fee2e2; color: #ef4444; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-stop-circle-fill"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.75rem;">Stopped</div>
                    <h3 class="mb-0 fw-bold text-danger">10</h3>
                    <small class="text-muted" style="font-size: 0.75rem;">17.9 % of total</small>
                </div>
            </div>
        </div>
    </div>

    <!-- Middle Row: Machine Status Donut Chart & Top Downtime Reasons -->
    <div class="row g-4 mb-4">
        <!-- Machine Status Donut Chart -->
        <div class="col-lg-6">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-4 bg-white">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h6 class="fw-bold mb-0 text-dark"><i class="bi bi-bar-chart-fill text-muted me-2"></i> Machine Status</h6>
                    <button class="btn btn-sm btn-white bg-white border text-secondary px-3 py-1 rounded-3 shadow-sm" style="font-size: 0.8rem;">
                        <i class="bi bi-calendar3 me-1"></i> This Month <i class="bi bi-chevron-down ms-1"></i>
                    </button>
                </div>
                <div class="d-flex align-items-center justify-content-around mt-3 flex-wrap">
                    <!-- Donut representation -->
                    <div class="position-relative d-flex justify-content-center align-items-center my-2" style="width: 140px; height: 140px; border-radius: 50%; background: conic-gradient(#16a34a 0% 75%, #eab308 75% 82.1%, #ef4444 82.1% 100%);">
                        <div class="bg-white rounded-circle shadow-sm" style="width: 80px; height: 80px;"></div>
                    </div>
                    <!-- Legend -->
                    <div class="d-flex flex-column gap-2" style="font-size: 0.85rem; min-width: 200px;">
                        <div class="d-flex justify-content-between">
                            <span><span class="rounded-circle d-inline-block me-2" style="width: 10px; height: 10px; background-color: #16a34a;"></span>Online</span>
                            <span class="fw-semibold text-dark">42 ( 75.0 % )</span>
                        </div>
                        <div class="d-flex justify-content-between">
                            <span><span class="rounded-circle d-inline-block me-2" style="width: 10px; height: 10px; background-color: #eab308;"></span>Under Maintenance</span>
                            <span class="fw-semibold text-dark">4 ( 7.1 % )</span>
                        </div>
                        <div class="d-flex justify-content-between">
                            <span><span class="rounded-circle d-inline-block me-2" style="width: 10px; height: 10px; background-color: #ef4444;"></span>Stopped</span>
                            <span class="fw-semibold text-dark">10 ( 17.9 % )</span>
                        </div>
                        <div class="d-flex justify-content-between text-muted">
                            <span><span class="rounded-circle d-inline-block me-2" style="width: 10px; height: 10px; background-color: #94a3b8;"></span>Offline</span>
                            <span class="fw-semibold">0 ( 0.0 % )</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Top Downtime Reasons -->
        <div class="col-lg-6">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-4 bg-white">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h6 class="fw-bold mb-0 text-dark"><i class="bi bi-clock-history text-muted me-2"></i> Top Downtime Reasons</h6>
                    <button class="btn btn-sm btn-white bg-white border text-secondary px-3 py-1 rounded-3 shadow-sm" style="font-size: 0.8rem;">
                        <i class="bi bi-calendar3 me-1"></i> This Month <i class="bi bi-chevron-down ms-1"></i>
                    </button>
                </div>
                <div class="d-flex flex-column gap-3 mt-3" style="font-size: 0.85rem;">
                    <!-- Reason 1 -->
                    <div class="d-flex align-items-center justify-content-between">
                        <span class="text-secondary" style="width: 110px;">Tool Change</span>
                        <div class="progress flex-grow-1 mx-3" style="height: 7px;">
                            <div class="progress-bar" style="width: 28%; background-color: #2563eb;"></div>
                        </div>
                        <span class="fw-bold text-dark" style="width: 40px; text-align: right;">28 %</span>
                    </div>
                    <!-- Reason 2 -->
                    <div class="d-flex align-items-center justify-content-between">
                        <span class="text-secondary" style="width: 110px;">Breakdown</span>
                        <div class="progress flex-grow-1 mx-3" style="height: 7px;">
                            <div class="progress-bar" style="width: 25%; background-color: #9333ea;"></div>
                        </div>
                        <span class="fw-bold text-dark" style="width: 40px; text-align: right;">25 %</span>
                    </div>
                    <!-- Reason 3 -->
                    <div class="d-flex align-items-center justify-content-between">
                        <span class="text-secondary" style="width: 110px;">Maintenance</span>
                        <div class="progress flex-grow-1 mx-3" style="height: 7px;">
                            <div class="progress-bar" style="width: 20%; background-color: #d97706;"></div>
                        </div>
                        <span class="fw-bold text-dark" style="width: 40px; text-align: right;">20 %</span>
                    </div>
                    <!-- Reason 4 -->
                    <div class="d-flex align-items-center justify-content-between">
                        <span class="text-secondary" style="width: 110px;">Power Failure</span>
                        <div class="progress flex-grow-1 mx-3" style="height: 7px;">
                            <div class="progress-bar" style="width: 15%; background-color: #16a34a;"></div>
                        </div>
                        <span class="fw-bold text-dark" style="width: 40px; text-align: right;">15 %</span>
                    </div>
                    <!-- Reason 5 -->
                    <div class="d-flex align-items-center justify-content-between">
                        <span class="text-secondary" style="width: 110px;">Other</span>
                        <div class="progress flex-grow-1 mx-3" style="height: 7px;">
                            <div class="progress-bar" style="width: 12%; background-color: #64748b;"></div>
                        </div>
                        <span class="fw-bold text-dark" style="width: 40px; text-align: right;">12 %</span>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Machine List Table Card -->
    <div class="card border-0 shadow-sm rounded-4 bg-white p-4 mb-4">
        <h5 class="fw-bold mb-3 text-dark">Machine List</h5>
        <div class="table-responsive">
            <table class="table align-middle mb-0" style="font-size: 0.88rem;">
                <thead style="background-color: #eef2f6; color: #475569;">
                    <tr>
                        <th class="py-2 px-3 fw-semibold">Machine Name</th>
                        <th class="py-2 px-2 fw-semibold">Machine Id</th>
                        <th class="py-2 px-2 fw-semibold">Type</th>
                        <th class="py-2 px-2 fw-semibold">Location</th>
                        <th class="py-2 px-2 fw-semibold text-center">Status</th>
                        <th class="py-2 px-2 fw-semibold text-center">utilization</th>
                        <th class="py-2 px-2 fw-semibold">Last Run</th>
                        <th class="py-2 px-2 fw-semibold text-center">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <!-- Row 1 -->
                    <tr>
                        <td class="py-3 px-3">
                            <div class="d-flex align-items-center gap-2">
                                <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 36px; height: 36px; background-color: #dbeafe; color: #2563eb;">
                                    <i class="bi bi-display"></i>
                                </div>
                                <span class="fw-semibold text-dark">CNC machine-01</span>
                            </div>
                        </td>
                        <td class="py-3 px-2 text-muted">MC-001</td>
                        <td class="py-3 px-2 text-dark">CNC</td>
                        <td class="py-3 px-2 text-muted">Production Hall - 1</td>
                        <td class="py-3 px-2 text-center">
                            <span class="badge rounded-pill fw-normal px-3 py-1" style="background-color: #dcfce7; color: #16a34a; border: 1px solid #86efac;">● Online</span>
                        </td>
                        <td class="py-3 px-2 text-center fw-semibold text-dark">85%</td>
                        <td class="py-3 px-2 text-muted">5 min ago</td>
                        <td class="py-3 px-2 text-center">
                            <button type="button" class="btn btn-sm btn-light border p-1 rounded-2"><i class="bi bi-eye text-muted"></i></button>
                            <button type="button" class="btn btn-sm btn-light border p-1 rounded-2 mx-1"><i class="bi bi-pencil text-muted"></i></button>
                            <button type="button" class="btn btn-sm btn-link text-muted p-0"><i class="bi bi-three-dots-vertical"></i></button>
                        </td>
                    </tr>
                    <!-- Row 2 -->
                    <tr>
                        <td class="py-3 px-3">
                            <div class="d-flex align-items-center gap-2">
                                <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 36px; height: 36px; background-color: #f3e8ff; color: #9333ea;">
                                    <i class="bi bi-gear"></i>
                                </div>
                                <span class="fw-semibold text-dark">Lathe machine-03</span>
                            </div>
                        </td>
                        <td class="py-3 px-2 text-muted">MC-002</td>
                        <td class="py-3 px-2 text-dark">Lathe</td>
                        <td class="py-3 px-2 text-muted">Production Hall - 2</td>
                        <td class="py-3 px-2 text-center">
                            <span class="badge rounded-pill fw-normal px-3 py-1" style="background-color: #fee2e2; color: #ef4444; border: 1px solid #fca5a5;">● Stopped</span>
                        </td>
                        <td class="py-3 px-2 text-center fw-semibold text-dark">0%</td>
                        <td class="py-3 px-2 text-muted">15 min ago</td>
                        <td class="py-3 px-2 text-center">
                            <button type="button" class="btn btn-sm btn-light border p-1 rounded-2"><i class="bi bi-eye text-muted"></i></button>
                            <button type="button" class="btn btn-sm btn-light border p-1 rounded-2 mx-1"><i class="bi bi-pencil text-muted"></i></button>
                            <button type="button" class="btn btn-sm btn-link text-muted p-0"><i class="bi bi-three-dots-vertical"></i></button>
                        </td>
                    </tr>
                    <!-- Row 3 -->
                    <tr>
                        <td class="py-3 px-3">
                            <div class="d-flex align-items-center gap-2">
                                <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 36px; height: 36px; background-color: #fef3c7; color: #d97706;">
                                    <i class="bi bi-fan"></i>
                                </div>
                                <span class="fw-semibold text-dark">Milling machine-01</span>
                            </div>
                        </td>
                        <td class="py-3 px-2 text-muted">MC-003</td>
                        <td class="py-3 px-2 text-dark">Milling</td>
                        <td class="py-3 px-2 text-muted">Production Hall - 3</td>
                        <td class="py-3 px-2 text-center">
                            <span class="badge rounded-pill fw-normal px-3 py-1" style="background-color: #fef3c7; color: #d97706; border: 1px solid #fcd34d;">● Maintenance</span>
                        </td>
                        <td class="py-3 px-2 text-center fw-semibold text-dark">0%</td>
                        <td class="py-3 px-2 text-muted">2 hours ago</td>
                        <td class="py-3 px-2 text-center">
                            <button type="button" class="btn btn-sm btn-light border p-1 rounded-2"><i class="bi bi-eye text-muted"></i></button>
                            <button type="button" class="btn btn-sm btn-light border p-1 rounded-2 mx-1"><i class="bi bi-pencil text-muted"></i></button>
                            <button type="button" class="btn btn-sm btn-link text-muted p-0"><i class="bi bi-three-dots-vertical"></i></button>
                        </td>
                    </tr>
                    <!-- Row 4 -->
                    <tr>
                        <td class="py-3 px-3">
                            <div class="d-flex align-items-center gap-2">
                                <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 36px; height: 36px; background-color: #fee2e2; color: #dc2626;">
                                    <i class="bi bi-tools"></i>
                                </div>
                                <span class="fw-semibold text-dark">Drill machine-01</span>
                            </div>
                        </td>
                        <td class="py-3 px-2 text-muted">MC-004</td>
                        <td class="py-3 px-2 text-dark">Drill</td>
                        <td class="py-3 px-2 text-muted">Production Hall - 1</td>
                        <td class="py-3 px-2 text-center">
                            <span class="badge rounded-pill fw-normal px-3 py-1" style="background-color: #dcfce7; color: #16a34a; border: 1px solid #86efac;">● Online</span>
                        </td>
                        <td class="py-3 px-2 text-center fw-semibold text-dark">72%</td>
                        <td class="py-3 px-2 text-muted">3 hours ago</td>
                        <td class="py-3 px-2 text-center">
                            <button type="button" class="btn btn-sm btn-light border p-1 rounded-2"><i class="bi bi-eye text-muted"></i></button>
                            <button type="button" class="btn btn-sm btn-light border p-1 rounded-2 mx-1"><i class="bi bi-pencil text-muted"></i></button>
                            <button type="button" class="btn btn-sm btn-link text-muted p-0"><i class="bi bi-three-dots-vertical"></i></button>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>

        <!-- Pagination -->
        <div class="d-flex justify-content-between align-items-center mt-3 pt-3 border-top">
            <span class="text-muted" style="font-size: 0.82rem;">Showing 1 to 4 of 56 machines</span>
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

    <!-- Full-Width Bottom Action Button: + Add New Machine -->
    <div class="d-grid mb-4">
        <a href="~/Machines/AddMachine.aspx" runat="server" class="btn btn-primary py-3 rounded-4 fw-bold fs-6 d-flex justify-content-center align-items-center gap-2 shadow-sm" style="background-color: #2563eb; border-color: #2563eb;">
            <i class="bi bi-plus-lg fs-5"></i> Add New Machine
        </a>
    </div>
</asp:Content>
