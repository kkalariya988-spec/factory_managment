<%@ Page Title="Reports & Analytics" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">Reports & Analytics</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Analyze performance and generate insightful reports</div>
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
        <!-- Total Production -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #dbeafe; color: #2563eb; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-arrow-repeat"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.75rem;">Total Production</div>
                    <h3 class="mb-0 fw-bold text-primary">12,458</h3>
                    <small class="text-muted" style="font-size: 0.75rem;">Units</small>
                </div>
            </div>
        </div>
        <!-- Avg Machine Utilization -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #dcfce7; color: #16a34a; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-clock-history"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.75rem;">Avg. Machine Utilization</div>
                    <h3 class="mb-0 fw-bold text-success">78.4 %</h3>
                    <small class="text-success" style="font-size: 0.75rem;">6.3% of total</small>
                </div>
            </div>
        </div>
        <!-- Total Output Value -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #f3e8ff; color: #9333ea; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-box-seam-fill"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.75rem;">Total output value</div>
                    <h3 class="mb-0 fw-bold" style="color: #9333ea;">₹45.6 Lakh</h3>
                    <small class="text-muted" style="font-size: 0.75rem;">15.8 % of total</small>
                </div>
            </div>
        </div>
        <!-- Total Orders Completed -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #fef3c7; color: #d97706; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-file-earmark-check-fill"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.75rem;">Total orders completed</div>
                    <h3 class="mb-0 fw-bold text-warning">152</h3>
                    <small class="text-muted" style="font-size: 0.75rem;">9.2% of total</small>
                </div>
            </div>
        </div>
    </div>

    <!-- Date Filter & Comparison Row -->
    <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-2">
        <div class="d-flex align-items-center gap-3">
            <div class="input-group bg-white rounded-3 shadow-sm border px-3 py-1" style="width: 230px;">
                <span class="input-group-text bg-transparent border-0 ps-0 text-muted"><i class="bi bi-calendar-event"></i></span>
                <input type="text" class="form-control border-0 shadow-none bg-transparent ps-1" value="May 25 - Jun 08,2026" style="font-size: 0.85rem;" />
            </div>
            <span class="text-muted" style="font-size: 0.85rem;">Compare with</span>
            <select class="form-select bg-white rounded-3 shadow-sm border py-2" style="width: 180px; font-size: 0.85rem;">
                <option selected>Previous period</option>
                <option>Previous month</option>
                <option>Previous year</option>
            </select>
        </div>
        <button type="button" class="btn btn-primary px-4 py-2 rounded-3 shadow-sm fw-medium d-flex align-items-center gap-2" style="background-color: #4379ee; border-color: #4379ee; font-size: 0.9rem;">
            <i class="bi bi-funnel"></i> Apply Filter
        </button>
    </div>

    <!-- Main Content Area: 3 Columns Grid -->
    <div class="row g-4 mb-4">
        <!-- Col 1: Production Trend Chart + Machine Utilization Table (4 cols) -->
        <div class="col-lg-4 d-flex flex-column gap-4">
            <!-- Production Trend Card -->
            <div class="card border-0 shadow-sm rounded-4 p-3 flex-grow-1" style="background-color: #0f172a; color: white;">
                <div class="d-flex justify-content-between align-items-center mb-2">
                    <span class="fw-bold" style="font-size: 0.9rem;"><i class="bi bi-bar-chart-line me-1"></i> Production Trend</span>
                    <span class="badge bg-secondary bg-opacity-25 text-light fw-normal px-2 py-1" style="font-size: 0.75rem;">Daily <i class="bi bi-chevron-down ms-1"></i></span>
                </div>
                <div style="height: 180px;">
                    <canvas id="productionTrendChart"></canvas>
                </div>
                <div class="d-flex justify-content-center gap-4 mt-2" style="font-size: 0.75rem;">
                    <div><span class="d-inline-block rounded-circle me-1" style="width: 8px; height: 8px; background-color: #facc15;"></span> Previous Period</div>
                    <div><span class="d-inline-block rounded-circle me-1" style="width: 8px; height: 8px; background-color: #ef4444;"></span> This Period</div>
                </div>
            </div>

            <!-- Machine Utilization Progress Bars -->
            <div class="card border-0 shadow-sm rounded-4 p-3">
                <div class="d-flex justify-content-between text-muted fw-semibold mb-3" style="font-size: 0.8rem;">
                    <span>Machine</span>
                    <span>Utilization</span>
                </div>
                <!-- CNC-01 -->
                <div class="mb-3">
                    <div class="d-flex justify-content-between mb-1" style="font-size: 0.82rem;">
                        <span class="fw-medium text-dark">CNC-01</span>
                        <span class="fw-bold text-dark">92.3 %</span>
                    </div>
                    <div class="progress" style="height: 5px;">
                        <div class="progress-bar bg-primary" style="width: 92.3%;"></div>
                    </div>
                </div>
                <!-- CNC-02 -->
                <div class="mb-3">
                    <div class="d-flex justify-content-between mb-1" style="font-size: 0.82rem;">
                        <span class="fw-medium text-dark">CNC-02</span>
                        <span class="fw-bold text-dark">85.6 %</span>
                    </div>
                    <div class="progress" style="height: 5px;">
                        <div class="progress-bar bg-primary" style="width: 85.6%;"></div>
                    </div>
                </div>
                <!-- CNC-03 -->
                <div class="mb-3">
                    <div class="d-flex justify-content-between mb-1" style="font-size: 0.82rem;">
                        <span class="fw-medium text-dark">CNC-03</span>
                        <span class="fw-bold text-dark">74.2 %</span>
                    </div>
                    <div class="progress" style="height: 5px;">
                        <div class="progress-bar bg-primary" style="width: 74.2%;"></div>
                    </div>
                </div>
                <!-- CNC-04 -->
                <div class="mb-3">
                    <div class="d-flex justify-content-between mb-1" style="font-size: 0.82rem;">
                        <span class="fw-medium text-dark">CNC-04</span>
                        <span class="fw-bold text-dark">68.9 %</span>
                    </div>
                    <div class="progress" style="height: 5px;">
                        <div class="progress-bar bg-primary" style="width: 68.9%;"></div>
                    </div>
                </div>
                <!-- CNC-05 -->
                <div>
                    <div class="d-flex justify-content-between mb-1" style="font-size: 0.82rem;">
                        <span class="fw-medium text-dark">CNC-05</span>
                        <span class="fw-bold text-dark">61.7 %</span>
                    </div>
                    <div class="progress" style="height: 5px;">
                        <div class="progress-bar bg-primary" style="width: 61.7%;"></div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Col 2: Production By Product Donut Chart (4 cols) -->
        <div class="col-lg-4">
            <div class="card border-0 shadow-sm rounded-4 p-4 h-100 d-flex flex-column justify-content-between">
                <div class="d-flex align-items-center gap-2 mb-2">
                    <i class="bi bi-pie-chart text-primary"></i>
                    <h6 class="fw-bold mb-0">Production By Product</h6>
                </div>
                <div class="my-auto position-relative" style="height: 220px;">
                    <canvas id="productDonutChart"></canvas>
                </div>
                <div class="row g-2 mt-3" style="font-size: 0.78rem;">
                    <div class="col-6">
                        <div class="d-flex align-items-center">
                            <span class="d-inline-block rounded-circle me-2" style="width: 10px; height: 10px; background-color: #10b981;"></span>
                            <div>
                                <div class="fw-semibold text-dark">Gear Housing</div>
                                <div class="text-muted">2980 (23.9%)</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="d-flex align-items-center">
                            <span class="d-inline-block rounded-circle me-2" style="width: 10px; height: 10px; background-color: #2563eb;"></span>
                            <div>
                                <div class="fw-semibold text-dark">Motor Bracket</div>
                                <div class="text-muted">1750 (14.1%)</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="d-flex align-items-center">
                            <span class="d-inline-block rounded-circle me-2" style="width: 10px; height: 10px; background-color: #ef4444;"></span>
                            <div>
                                <div class="fw-semibold text-dark">Shaft Holder</div>
                                <div class="text-muted">2450 (19.7%)</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="d-flex align-items-center">
                            <span class="d-inline-block rounded-circle me-2" style="width: 10px; height: 10px; background-color: #f97316;"></span>
                            <div>
                                <div class="fw-semibold text-dark">End Plate</div>
                                <div class="text-muted">1450 (11.6%)</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="d-flex align-items-center">
                            <span class="d-inline-block rounded-circle me-2" style="width: 10px; height: 10px; background-color: #eab308;"></span>
                            <div>
                                <div class="fw-semibold text-dark">Valve Block</div>
                                <div class="text-muted">1980 (15.9%)</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="d-flex align-items-center">
                            <span class="d-inline-block rounded-circle me-2" style="width: 10px; height: 10px; background-color: #8b5cf6;"></span>
                            <div>
                                <div class="fw-semibold text-dark">Others</div>
                                <div class="text-muted">1848 (14.8%)</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Col 3: Quick Report List (4 cols) -->
        <div class="col-lg-4">
            <div class="card border-0 shadow-sm rounded-4 p-4 h-100 d-flex flex-column justify-content-between">
                <div>
                    <div class="d-flex align-items-center gap-2 mb-3">
                        <i class="bi bi-file-earmark-text text-primary"></i>
                        <h6 class="fw-bold mb-0">Quick Report</h6>
                    </div>
                    <div class="d-flex flex-column gap-2">
                        <a href="#" class="btn btn-light bg-light border-0 text-start py-2 px-3 rounded-3 text-secondary text-truncate" style="font-size: 0.82rem;">
                            <i class="bi bi-file-earmark-bar-graph me-2"></i> Production Report
                        </a>
                        <a href="#" class="btn btn-light bg-light border-0 text-start py-2 px-3 rounded-3 text-secondary text-truncate" style="font-size: 0.82rem;">
                            <i class="bi bi-file-earmark-spreadsheet me-2"></i> Machine utilization Report
                        </a>
                        <a href="#" class="btn btn-light bg-light border-0 text-start py-2 px-3 rounded-3 text-secondary text-truncate" style="font-size: 0.82rem;">
                            <i class="bi bi-file-earmark-diff me-2"></i> Inventory Summary Report
                        </a>
                        <a href="#" class="btn btn-light bg-light border-0 text-start py-2 px-3 rounded-3 text-secondary text-truncate" style="font-size: 0.82rem;">
                            <i class="bi bi-file-earmark-text me-2"></i> Purchase Report
                        </a>
                        <a href="#" class="btn btn-light bg-light border-0 text-start py-2 px-3 rounded-3 text-secondary text-truncate" style="font-size: 0.82rem;">
                            <i class="bi bi-file-earmark-check me-2"></i> Supplier Performance Report
                        </a>
                        <a href="#" class="btn btn-light bg-light border-0 text-start py-2 px-3 rounded-3 text-secondary text-truncate" style="font-size: 0.82rem;">
                            <i class="bi bi-file-earmark-medical me-2"></i> Quality Report
                        </a>
                        <a href="#" class="btn btn-light bg-light border-0 text-start py-2 px-3 rounded-3 text-secondary text-truncate" style="font-size: 0.82rem;">
                            <i class="bi bi-file-earmark-x me-2"></i> Downtime Report
                        </a>
                        <a href="#" class="btn btn-light bg-light border-0 text-start py-2 px-3 rounded-3 text-secondary text-truncate" style="font-size: 0.82rem;">
                            <i class="bi bi-file-earmark-person me-2"></i> Employee Performance Report
                        </a>
                    </div>
                </div>
                <div class="mt-3">
                    <button type="button" class="btn btn-outline-primary w-100 py-2 rounded-3 fw-medium" style="font-size: 0.85rem;">View All</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Bottom Full Width Action Button -->
    <div class="d-grid mt-2 mb-4">
        <a href="~/ReportsAnalytics/AddReport" runat="server" class="btn btn-primary py-2 rounded-3 fw-bold d-flex justify-content-center align-items-center gap-2" style="background-color: #4379ee; border-color: #4379ee;">
            <i class="bi bi-plus-lg fs-5"></i> New Report
        </a>
    </div>

    <!-- Chart.js Script Initializer -->
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            // Production Trend Line Chart
            const trendCtx = document.getElementById('productionTrendChart');
            if (trendCtx) {
                new Chart(trendCtx, {
                    type: 'line',
                    data: {
                        labels: ['25 May', '26 May', '27 May', '28 May', '29 May', '30 May', '31 May', '01 June', '02 June', '03 June', '04 June', '05 June', '06 June', '07 June', '08 June'],
                        datasets: [
                            {
                                label: 'This Period',
                                data: [1500, 1400, 1450, 1380, 1420, 1600, 1500, 1750, 1600, 1550, 1650, 1500, 1580, 1480, 1450],
                                borderColor: '#ef4444',
                                backgroundColor: 'transparent',
                                tension: 0.3,
                                borderWidth: 2,
                                pointRadius: 2
                            },
                            {
                                label: 'Previous Period',
                                data: [1200, 1150, 1300, 1250, 1280, 1400, 1350, 1500, 1450, 1380, 1420, 1300, 1350, 1280, 1200],
                                borderColor: '#facc15',
                                backgroundColor: 'transparent',
                                tension: 0.3,
                                borderWidth: 2,
                                pointRadius: 2
                            }
                        ]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        plugins: {
                            legend: { display: false }
                        },
                        scales: {
                            x: {
                                ticks: { color: '#94a3b8', font: { size: 9 } },
                                grid: { display: false }
                            },
                            y: {
                                ticks: { color: '#94a3b8', font: { size: 9 } },
                                grid: { color: 'rgba(255, 255, 255, 0.1)' }
                            }
                        }
                    }
                });
            }

            // Product Donut Chart
            const donutCtx = document.getElementById('productDonutChart');
            if (donutCtx) {
                new Chart(donutCtx, {
                    type: 'doughnut',
                    data: {
                        labels: ['Gear Housing', 'Motor Bracket', 'Shaft Holder', 'End Plate', 'Valve Block', 'Others'],
                        datasets: [{
                            data: [23.9, 14.1, 19.7, 11.6, 15.9, 14.8],
                            backgroundColor: ['#10b981', '#2563eb', '#ef4444', '#f97316', '#eab308', '#8b5cf6'],
                            borderWidth: 0
                        }]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        plugins: {
                            legend: { display: false }
                        },
                        cutout: '68%'
                    }
                });
            }
        });
    </script>
</asp:Content>
