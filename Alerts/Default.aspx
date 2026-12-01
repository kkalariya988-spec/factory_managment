<%@ Page Title="Alerts" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">Alerts</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Monitor and manage factory alerts in real-time</div>
        </div>
        <div class="d-flex align-items-center gap-3">
            <div class="input-group" style="width: 250px;">
                <input type="text" class="form-control bg-white" placeholder="Search here....." aria-label="Search" style="border-radius: 20px 0 0 20px; border-right: none;" />
                <span class="input-group-text bg-white" style="border-radius: 0 20px 20px 0; border-left: none;">
                    <i class="bi bi-search text-muted"></i>
                </span>
            </div>
            <div class="d-flex align-items-center bg-white px-3 py-2 rounded-pill shadow-sm">
                <div class="bg-primary bg-opacity-10 text-primary rounded-circle d-flex justify-content-center align-items-center me-2" style="width: 30px; height: 30px;">
                    <i class="bi bi-person-fill"></i>
                </div>
                <span class="fw-semibold" style="font-size: 0.9rem;">Admin <i class="bi bi-chevron-down ms-1" style="font-size: 0.7rem;"></i></span>
            </div>
        </div>
    </div>

    <!-- Top Metric Cards (4 Columns) -->
    <div class="row mb-4 g-3 row-cols-1 row-cols-md-4">
        <!-- Total Alerts -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #fee2e2; color: #ef4444; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-bell-fill"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.75rem;">Total Alerts</div>
                    <h3 class="mb-0 fw-bold text-danger">128</h3>
                    <small class="text-muted" style="font-size: 0.75rem;">All time alerts</small>
                </div>
            </div>
        </div>
        <!-- Critical Alerts -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #ffedd5; color: #ea580c; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-exclamation-triangle-fill"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.75rem;">Critical Alerts</div>
                    <h3 class="mb-0 fw-bold" style="color: #ea580c;">12</h3>
                    <small class="text-danger" style="font-size: 0.75rem;">Require immediate action</small>
                </div>
            </div>
        </div>
        <!-- Warnings -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #fef3c7; color: #d97706; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-exclamation-circle-fill"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.75rem;">Warnings</div>
                    <h3 class="mb-0 fw-bold text-warning">48</h3>
                    <small class="text-muted" style="font-size: 0.75rem;">Need attention</small>
                </div>
            </div>
        </div>
        <!-- Resolved -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #dcfce7; color: #16a34a; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-check2-circle"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.75rem;">Resolved</div>
                    <h3 class="mb-0 fw-bold text-success">68</h3>
                    <small class="text-success" style="font-size: 0.75rem;">This month</small>
                </div>
            </div>
        </div>
    </div>

    <!-- Filter Bar Row -->
    <div class="row g-2 mb-4 align-items-center">
        <div class="col-md-3">
            <div class="input-group bg-white rounded-3 shadow-sm border px-3 py-1">
                <span class="input-group-text bg-transparent border-0 ps-0 text-muted"><i class="bi bi-calendar-event"></i></span>
                <input type="text" class="form-control border-0 shadow-none bg-transparent ps-1" value="May 25 - Jun 08, 2026" style="font-size: 0.85rem;" />
            </div>
        </div>
        <div class="col-md-3">
            <select class="form-select bg-white rounded-3 shadow-sm border py-2" style="font-size: 0.85rem;">
                <option selected>All Categories</option>
                <option>Critical</option>
                <option>Inventory</option>
                <option>Maintenance</option>
                <option>System</option>
            </select>
        </div>
        <div class="col-md-2">
            <select class="form-select bg-white rounded-3 shadow-sm border py-2" style="font-size: 0.85rem;">
                <option selected>All Status</option>
                <option>New</option>
                <option>In Progress</option>
                <option>Resolved</option>
            </select>
        </div>
        <div class="col-md-3">
            <select class="form-select bg-white rounded-3 shadow-sm border py-2" style="font-size: 0.85rem;">
                <option selected>All Machines</option>
                <option>CNC-01</option>
                <option>CNC-02</option>
                <option>CNC-03</option>
                <option>Air Compressor-1</option>
            </select>
        </div>
        <div class="col-md-1">
            <button type="button" class="btn btn-primary w-100 py-2 rounded-3 shadow-sm fw-medium" style="background-color: #4379ee; border-color: #4379ee; font-size: 0.85rem;">
                Filter
            </button>
        </div>
    </div>

    <!-- Main Grid: Alerts List (8 cols) & Overview / Recent Alerts (4 cols) -->
    <div class="row g-4 mb-4">
        <!-- Left: Alerts List (8 cols) -->
        <div class="col-lg-8">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-4">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h5 class="fw-bold mb-0">Alerts List</h5>
                    <div class="d-flex align-items-center gap-2">
                        <span class="text-muted" style="font-size: 0.8rem;">Sort by:</span>
                        <select class="form-select form-select-sm" style="width: 130px; font-size: 0.8rem;">
                            <option selected>Newest First</option>
                            <option>Oldest First</option>
                            <option>Severity</option>
                        </select>
                    </div>
                </div>

                <div class="table-responsive">
                    <table class="table align-middle mb-0" style="font-size: 0.85rem;">
                        <thead style="background-color: #fafbfc; color: #64748b;">
                            <tr>
                                <th class="py-2 px-3 fw-semibold">Alert</th>
                                <th class="py-2 px-2 fw-semibold">Category</th>
                                <th class="py-2 px-2 fw-semibold">Machine</th>
                                <th class="py-2 px-2 fw-semibold">Time</th>
                                <th class="py-2 px-2 fw-semibold">Status</th>
                                <th class="py-2 px-2 fw-semibold text-center">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <!-- Item 1 -->
                            <tr>
                                <td class="py-3 px-3">
                                    <div class="fw-semibold text-dark">High Temperature Detected</div>
                                    <div class="text-muted" style="font-size: 0.75rem;">Temperature exceeded 85°C</div>
                                </td>
                                <td class="py-3 px-2">
                                    <span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #fee2e2; color: #dc2626;">Critical</span>
                                </td>
                                <td class="py-3 px-2 text-muted">CNC-02</td>
                                <td class="py-3 px-2 text-muted" style="font-size: 0.75rem;">08 Jun, 2026<br />10:24 AM</td>
                                <td class="py-3 px-2">
                                    <span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #fee2e2; color: #dc2626;">New</span>
                                </td>
                                <td class="py-3 px-2 text-center">
                                    <span class="d-inline-block rounded-circle" style="width: 8px; height: 8px; background-color: #3b82f6;"></span>
                                </td>
                            </tr>

                            <!-- Item 2 -->
                            <tr>
                                <td class="py-3 px-3">
                                    <div class="fw-semibold text-dark">Voltage Fluctuation</div>
                                    <div class="text-muted" style="font-size: 0.75rem;">Supply voltage is unstable</div>
                                </td>
                                <td class="py-3 px-2">
                                    <span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #fee2e2; color: #dc2626;">Critical</span>
                                </td>
                                <td class="py-3 px-2 text-muted">CNC-01</td>
                                <td class="py-3 px-2 text-muted" style="font-size: 0.75rem;">08 Jun, 2026<br />09:58 AM</td>
                                <td class="py-3 px-2">
                                    <span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #fee2e2; color: #dc2626;">New</span>
                                </td>
                                <td class="py-3 px-2 text-center">
                                    <span class="d-inline-block rounded-circle" style="width: 8px; height: 8px; background-color: #3b82f6;"></span>
                                </td>
                            </tr>

                            <!-- Item 3 -->
                            <tr>
                                <td class="py-3 px-3">
                                    <div class="fw-semibold text-dark">Low Material Stock</div>
                                    <div class="text-muted" style="font-size: 0.75rem;">Gear Housing below minimum level</div>
                                </td>
                                <td class="py-3 px-2">
                                    <span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #fef3c7; color: #d97706;">Inventory</span>
                                </td>
                                <td class="py-3 px-2 text-muted">—</td>
                                <td class="py-3 px-2 text-muted" style="font-size: 0.75rem;">08 Jun, 2026<br />09:30 AM</td>
                                <td class="py-3 px-2">
                                    <span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #dbeafe; color: #2563eb;">In Progress</span>
                                </td>
                                <td class="py-3 px-2 text-center">
                                    <span class="d-inline-block rounded-circle" style="width: 8px; height: 8px; background-color: #3b82f6;"></span>
                                </td>
                            </tr>

                            <!-- Item 4 -->
                            <tr>
                                <td class="py-3 px-3">
                                    <div class="fw-semibold text-dark">Machine Maintenance Due</div>
                                    <div class="text-muted" style="font-size: 0.75rem;">Scheduled maintenance is overdue</div>
                                </td>
                                <td class="py-3 px-2">
                                    <span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #e0f2fe; color: #0284c7;">Maintenance</span>
                                </td>
                                <td class="py-3 px-2 text-muted">CNC-03</td>
                                <td class="py-3 px-2 text-muted" style="font-size: 0.75rem;">08 Jun, 2026<br />08:45 AM</td>
                                <td class="py-3 px-2">
                                    <span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #dbeafe; color: #2563eb;">In Progress</span>
                                </td>
                                <td class="py-3 px-2 text-center">
                                    <span class="d-inline-block rounded-circle" style="width: 8px; height: 8px; background-color: #3b82f6;"></span>
                                </td>
                            </tr>

                            <!-- Item 5 -->
                            <tr>
                                <td class="py-3 px-3">
                                    <div class="fw-semibold text-dark">Lubrication Completed</div>
                                    <div class="text-muted" style="font-size: 0.75rem;">Lubrication task completed</div>
                                </td>
                                <td class="py-3 px-2">
                                    <span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #e0f2fe; color: #0284c7;">Maintenance</span>
                                </td>
                                <td class="py-3 px-2 text-muted">CNC-01</td>
                                <td class="py-3 px-2 text-muted" style="font-size: 0.75rem;">08 Jun, 2026<br />08:10 AM</td>
                                <td class="py-3 px-2">
                                    <span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #dcfce7; color: #16a34a;">Resolved</span>
                                </td>
                                <td class="py-3 px-2 text-center">
                                    <span class="d-inline-block rounded-circle" style="width: 8px; height: 8px; background-color: #3b82f6;"></span>
                                </td>
                            </tr>

                            <!-- Item 6 -->
                            <tr>
                                <td class="py-3 px-3">
                                    <div class="fw-semibold text-dark">Low Air Pressure</div>
                                    <div class="text-muted" style="font-size: 0.75rem;">Air pressure below threshold</div>
                                </td>
                                <td class="py-3 px-2">
                                    <span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #fef3c7; color: #d97706;">System</span>
                                </td>
                                <td class="py-3 px-2 text-muted">Air Compressor-1</td>
                                <td class="py-3 px-2 text-muted" style="font-size: 0.75rem;">07 Jun, 2026<br />05:40 PM</td>
                                <td class="py-3 px-2">
                                    <span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #dcfce7; color: #16a34a;">Resolved</span>
                                </td>
                                <td class="py-3 px-2 text-center">
                                    <span class="d-inline-block rounded-circle" style="width: 8px; height: 8px; background-color: #3b82f6;"></span>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Right: Alerts Overview & Recent Alert Summary (4 cols) -->
        <div class="col-lg-4 d-flex flex-column gap-3">
            <!-- Alerts Overview Donut Card -->
            <div class="card border-0 shadow-sm rounded-4 p-3">
                <h6 class="fw-bold mb-3" style="font-size: 0.9rem;">Alerts Overview</h6>
                <div class="d-flex align-items-center">
                    <div style="width: 140px; height: 140px; position: relative;">
                        <canvas id="alertsOverviewChart"></canvas>
                        <div class="position-absolute top-50 start-50 translate-middle text-center">
                            <h5 class="fw-bold mb-0 text-dark">128</h5>
                            <small class="text-muted" style="font-size: 0.65rem;">Total Alerts</small>
                        </div>
                    </div>
                    <div class="ms-3 flex-grow-1" style="font-size: 0.78rem;">
                        <div class="d-flex align-items-center justify-content-between mb-1">
                            <div><span class="d-inline-block rounded-circle me-1" style="width: 8px; height: 8px; background-color: #ef4444;"></span> Critical</div>
                            <span class="text-muted">12 (9.4%)</span>
                        </div>
                        <div class="d-flex align-items-center justify-content-between mb-1">
                            <div><span class="d-inline-block rounded-circle me-1" style="width: 8px; height: 8px; background-color: #f97316;"></span> Warnings</div>
                            <span class="text-muted">48 (37.5%)</span>
                        </div>
                        <div class="d-flex align-items-center justify-content-between mb-1">
                            <div><span class="d-inline-block rounded-circle me-1" style="width: 8px; height: 8px; background-color: #2563eb;"></span> In Progress</div>
                            <span class="text-muted">20 (15.6%)</span>
                        </div>
                        <div class="d-flex align-items-center justify-content-between">
                            <div><span class="d-inline-block rounded-circle me-1" style="width: 8px; height: 8px; background-color: #10b981;"></span> Resolved</div>
                            <span class="text-muted">68 (53.1%)</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Recent Alert Summary List Card -->
            <div class="card border-0 shadow-sm rounded-4 p-3 flex-grow-1 d-flex flex-column justify-content-between">
                <div>
                    <h6 class="fw-bold mb-3" style="font-size: 0.9rem;">Recent Alert Summary</h6>
                    <div class="d-flex flex-column gap-3">
                        <div class="d-flex justify-content-between align-items-center pb-2 border-bottom">
                            <div>
                                <div class="fw-semibold text-dark" style="font-size: 0.82rem;">High Temperature Detected</div>
                                <div class="text-muted" style="font-size: 0.75rem;">CNC-02 . 10:24 AM</div>
                            </div>
                            <i class="bi bi-chevron-right text-muted" style="font-size: 0.8rem;"></i>
                        </div>
                        <div class="d-flex justify-content-between align-items-center pb-2 border-bottom">
                            <div>
                                <div class="fw-semibold text-dark" style="font-size: 0.82rem;">Voltage Fluctuation</div>
                                <div class="text-muted" style="font-size: 0.75rem;">CNC-01 . 09:58 AM</div>
                            </div>
                            <i class="bi bi-chevron-right text-muted" style="font-size: 0.8rem;"></i>
                        </div>
                        <div class="d-flex justify-content-between align-items-center pb-2 border-bottom">
                            <div>
                                <div class="fw-semibold text-dark" style="font-size: 0.82rem;">Low Material Stock</div>
                                <div class="text-muted" style="font-size: 0.75rem;">- .  09:30 AM</div>
                            </div>
                            <i class="bi bi-chevron-right text-muted" style="font-size: 0.8rem;"></i>
                        </div>
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <div class="fw-semibold text-dark" style="font-size: 0.82rem;">Machine Maintenance Due</div>
                                <div class="text-muted" style="font-size: 0.75rem;">CNC-03 . 08:45 AM</div>
                            </div>
                            <i class="bi bi-chevron-right text-muted" style="font-size: 0.8rem;"></i>
                        </div>
                    </div>
                </div>
                <div class="mt-3 text-center">
                    <a href="#" class="text-primary text-decoration-none fw-semibold" style="font-size: 0.82rem;">View All Alerts</a>
                </div>
            </div>
        </div>
    </div>

    <!-- Bottom Full Width Add New Alert Button -->
    <div class="d-grid mt-2 mb-4">
        <a href="~/Alerts/AddAlert" runat="server" class="btn btn-primary py-2 rounded-3 fw-bold d-flex justify-content-center align-items-center gap-2" style="background-color: #4379ee; border-color: #4379ee;">
            <i class="bi bi-plus-lg fs-5"></i> Add New Alert
        </a>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function () {
            const chartElem = document.getElementById('alertsOverviewChart');
            if (chartElem) {
                new Chart(chartElem, {
                    type: 'doughnut',
                    data: {
                        labels: ['Critical', 'Warnings', 'In Progress', 'Resolved'],
                        datasets: [{
                            data: [12, 48, 20, 68],
                            backgroundColor: ['#ef4444', '#f97316', '#2563eb', '#10b981'],
                            borderWidth: 0
                        }]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        plugins: {
                            legend: { display: false }
                        },
                        cutout: '72%'
                    }
                });
            }
        });
    </script>
</asp:Content>
