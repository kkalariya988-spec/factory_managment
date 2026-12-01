<%@ Page Title="Production Monitoring" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ProductionMonitoring.aspx.cs" Inherits="factorymanagment.Machines.ProductionMonitoring" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header with Breadcrumbs, Search & Admin Profile -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold text-dark">Production Monitoring</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Home &gt; Machines &gt; Production Monitoring</div>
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

    <!-- 4 Top Cards matching Screenshot 2026-10-05 002231.png -->
    <div class="row mb-4 g-3 row-cols-1 row-cols-md-4">
        <!-- 08 Production Lines -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #dbeafe; color: #2563eb; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-activity"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold text-dark">08</h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Production Lines</div>
                </div>
            </div>
        </div>
        <!-- BATCH-2026 -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #dcfce7; color: #16a34a; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-box-seam"></i>
                </div>
                <div>
                    <h5 class="mb-0 fw-bold text-success">BATCH-2026</h5>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Current Batch</div>
                </div>
            </div>
        </div>
        <!-- 5,000 Units -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #fef3c7; color: #d97706; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-bullseye"></i>
                </div>
                <div>
                    <h4 class="mb-0 fw-bold text-warning">5,000 Units</h4>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Today 's Target</div>
                </div>
            </div>
        </div>
        <!-- 3,650 Units -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #fee2e2; color: #ef4444; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-check-circle-fill"></i>
                </div>
                <div>
                    <h4 class="mb-0 fw-bold text-danger">3,650 Units</h4>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Completed</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Middle Row: Production Progress & Shift Details -->
    <div class="row g-4 mb-4">
        <!-- Production Progress -->
        <div class="col-lg-7">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-4 bg-white">
                <div class="d-flex justify-content-between align-items-center mb-2">
                    <h6 class="fw-bold mb-0 text-dark">Production Progress</h6>
                    <span class="fw-bold text-primary" style="font-size: 0.9rem;">73%</span>
                </div>
                <div class="text-muted mb-2" style="font-size: 0.8rem;">Today's Production</div>
                <div class="progress mb-4" style="height: 8px;">
                    <div class="progress-bar" style="width: 73%; background-color: #2563eb;"></div>
                </div>
                <div class="d-flex justify-content-between text-secondary" style="font-size: 0.82rem;">
                    <div>
                        <span class="text-muted">Completed :</span>
                        <div class="fw-bold text-primary">3,650 Units</div>
                    </div>
                    <div>
                        <span class="text-muted">Remaining :</span>
                        <div class="fw-bold text-primary">1,350 Units</div>
                    </div>
                    <div>
                        <span class="text-muted">Estimated Completion :</span>
                        <div class="fw-bold text-primary">03:45 PM</div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Shift Details : Shift A -->
        <div class="col-lg-5">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-4 bg-white">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h6 class="fw-bold mb-0 text-dark">Shift Details : Shift A</h6>
                    <span class="badge rounded-pill fw-normal px-3 py-1" style="background-color: #dcfce7; color: #16a34a; border: 1px solid #86efac;">Running</span>
                </div>
                <div class="row g-3" style="font-size: 0.85rem;">
                    <div class="col-6">
                        <span class="text-muted">Operator :</span>
                        <span class="fw-semibold text-dark ms-1">ABC</span>
                    </div>
                    <div class="col-6">
                        <span class="text-muted">Start Time :</span>
                        <span class="fw-semibold text-dark ms-1">08 : 00 AM</span>
                    </div>
                    <div class="col-6">
                        <span class="text-muted">End Time :</span>
                        <span class="fw-semibold text-dark ms-1">08 : 00 AM</span>
                    </div>
                    <div class="col-6">
                        <span class="text-muted">End Time :</span>
                        <span class="fw-semibold text-dark ms-1">04 : 00 PM</span>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Production Line Status Table -->
    <div class="card border-0 shadow-sm rounded-4 bg-white p-4 mb-4">
        <h5 class="fw-bold mb-3 text-dark">Production Line Status</h5>
        <div class="table-responsive">
            <table class="table align-middle mb-0" style="font-size: 0.88rem;">
                <thead style="background-color: #eef2f6; color: #475569;">
                    <tr>
                        <th class="py-2 px-3 fw-semibold">Line</th>
                        <th class="py-2 px-2 fw-semibold text-center">Status</th>
                        <th class="py-2 px-2 fw-semibold">Current Batch</th>
                        <th class="py-2 px-2 fw-semibold">Target</th>
                        <th class="py-2 px-2 fw-semibold">Completed</th>
                        <th class="py-2 px-2 fw-semibold">Remaining</th>
                        <th class="py-2 px-2 fw-semibold" style="width: 180px;">Progress</th>
                        <th class="py-2 px-2 text-center"></th>
                    </tr>
                </thead>
                <tbody>
                    <!-- Row 1 -->
                    <tr>
                        <td class="py-3 px-3">
                            <div class="d-flex align-items-center gap-2">
                                <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 36px; height: 36px; background-color: #dcfce7; color: #16a34a;">
                                    <i class="bi bi-buildings"></i>
                                </div>
                                <span class="fw-semibold text-dark">Production Line 01</span>
                            </div>
                        </td>
                        <td class="py-3 px-2 text-center">
                            <span class="badge rounded-pill fw-normal px-3 py-1" style="background-color: #dcfce7; color: #16a34a; border: 1px solid #86efac;">Running</span>
                        </td>
                        <td class="py-3 px-2 text-dark fw-medium">BATCH - 2026</td>
                        <td class="py-3 px-2 text-muted">1000 Units</td>
                        <td class="py-3 px-2 text-primary fw-semibold">820 Units</td>
                        <td class="py-3 px-2 text-dark">180 Units</td>
                        <td class="py-3 px-2">
                            <div class="d-flex align-items-center gap-2">
                                <span class="fw-bold text-dark" style="font-size: 0.8rem; width: 35px;">82%</span>
                                <div class="progress flex-grow-1" style="height: 6px;">
                                    <div class="progress-bar" style="width: 82%; background-color: #2563eb;"></div>
                                </div>
                            </div>
                        </td>
                        <td class="py-3 px-2 text-center text-muted"><i class="bi bi-chevron-right"></i></td>
                    </tr>
                    <!-- Row 2 -->
                    <tr>
                        <td class="py-3 px-3">
                            <div class="d-flex align-items-center gap-2">
                                <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 36px; height: 36px; background-color: #dcfce7; color: #16a34a;">
                                    <i class="bi bi-buildings"></i>
                                </div>
                                <span class="fw-semibold text-dark">Production Line 02</span>
                            </div>
                        </td>
                        <td class="py-3 px-2 text-center">
                            <span class="badge rounded-pill fw-normal px-3 py-1" style="background-color: #dcfce7; color: #16a34a; border: 1px solid #86efac;">Running</span>
                        </td>
                        <td class="py-3 px-2 text-dark fw-medium">BATCH - 2026</td>
                        <td class="py-3 px-2 text-muted">1200 Units</td>
                        <td class="py-3 px-2 text-primary fw-semibold">960 Units</td>
                        <td class="py-3 px-2 text-dark">240 Units</td>
                        <td class="py-3 px-2">
                            <div class="d-flex align-items-center gap-2">
                                <span class="fw-bold text-dark" style="font-size: 0.8rem; width: 35px;">80%</span>
                                <div class="progress flex-grow-1" style="height: 6px;">
                                    <div class="progress-bar" style="width: 80%; background-color: #2563eb;"></div>
                                </div>
                            </div>
                        </td>
                        <td class="py-3 px-2 text-center text-muted"><i class="bi bi-chevron-right"></i></td>
                    </tr>
                    <!-- Row 3 -->
                    <tr>
                        <td class="py-3 px-3">
                            <div class="d-flex align-items-center gap-2">
                                <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 36px; height: 36px; background-color: #dcfce7; color: #16a34a;">
                                    <i class="bi bi-buildings"></i>
                                </div>
                                <span class="fw-semibold text-dark">Production Line 03</span>
                            </div>
                        </td>
                        <td class="py-3 px-2 text-center">
                            <span class="badge rounded-pill fw-normal px-3 py-1" style="background-color: #fee2e2; color: #ef4444; border: 1px solid #fca5a5;">Maintenance</span>
                        </td>
                        <td class="py-3 px-2 text-muted">—</td>
                        <td class="py-3 px-2 text-muted">—</td>
                        <td class="py-3 px-2 text-muted">—</td>
                        <td class="py-3 px-2 text-muted">—</td>
                        <td class="py-3 px-2">
                            <div class="d-flex align-items-center gap-2">
                                <span class="fw-bold text-dark" style="font-size: 0.8rem; width: 35px;">0%</span>
                                <div class="progress flex-grow-1" style="height: 6px;">
                                    <div class="progress-bar" style="width: 0%; background-color: #2563eb;"></div>
                                </div>
                            </div>
                        </td>
                        <td class="py-3 px-2 text-center text-muted"><i class="bi bi-chevron-right"></i></td>
                    </tr>
                    <!-- Row 4 -->
                    <tr>
                        <td class="py-3 px-3">
                            <div class="d-flex align-items-center gap-2">
                                <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 36px; height: 36px; background-color: #dcfce7; color: #16a34a;">
                                    <i class="bi bi-buildings"></i>
                                </div>
                                <span class="fw-semibold text-dark">Production Line 04</span>
                            </div>
                        </td>
                        <td class="py-3 px-2 text-center">
                            <span class="badge rounded-pill fw-normal px-3 py-1" style="background-color: #fee2e2; color: #ef4444; border: 1px solid #fca5a5;">Maintenance</span>
                        </td>
                        <td class="py-3 px-2 text-muted">—</td>
                        <td class="py-3 px-2 text-muted">—</td>
                        <td class="py-3 px-2 text-muted">—</td>
                        <td class="py-3 px-2 text-muted">—</td>
                        <td class="py-3 px-2">
                            <div class="d-flex align-items-center gap-2">
                                <span class="fw-bold text-dark" style="font-size: 0.8rem; width: 35px;">0%</span>
                                <div class="progress flex-grow-1" style="height: 6px;">
                                    <div class="progress-bar" style="width: 0%; background-color: #2563eb;"></div>
                                </div>
                            </div>
                        </td>
                        <td class="py-3 px-2 text-center text-muted"><i class="bi bi-chevron-right"></i></td>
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

    <!-- Full Width Bottom Button: Back to Machine -->
    <div class="d-grid mb-4">
        <a href="~/Machines/Default.aspx" runat="server" class="btn btn-primary py-3 rounded-4 fw-bold fs-6 d-flex justify-content-center align-items-center gap-2 shadow-sm" style="background-color: #2563eb; border-color: #2563eb;">
            <i class="bi bi-arrow-left fs-5"></i> Back to Machine
        </a>
    </div>
</asp:Content>
