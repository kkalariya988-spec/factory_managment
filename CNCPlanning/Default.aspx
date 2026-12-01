<%@ Page Title="CNC Planning" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="factorymanagment.CNCPlanning.Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">CNC Planning</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Plan and schedule CNC machining jobs efficiently</div>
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
        <!-- Total Plans -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #dbeafe; color: #2563eb; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-journal-text"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.75rem;">Total Plans</div>
                    <h3 class="mb-0 fw-bold text-primary">24</h3>
                    <small class="text-muted" style="font-size: 0.75rem;">All CNC Plans</small>
                </div>
            </div>
        </div>
        <!-- Planned Jobs -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #dcfce7; color: #16a34a; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-check-circle-fill"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.75rem;">Planned Jobs</div>
                    <h3 class="mb-0 fw-bold text-success">18</h3>
                    <small class="text-success" style="font-size: 0.75rem;">This Month</small>
                </div>
            </div>
        </div>
        <!-- In Progress -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #f3e8ff; color: #9333ea; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-clock-fill"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.75rem;">In Progress</div>
                    <h3 class="mb-0 fw-bold" style="color: #9333ea;">5</h3>
                    <small class="text-muted" style="font-size: 0.75rem;">Currently Running</small>
                </div>
            </div>
        </div>
        <!-- Pending -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #fef3c7; color: #d97706; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-calendar3"></i>
                </div>
                <div>
                    <div class="text-muted fw-semibold mb-1" style="font-size: 0.75rem;">Pending</div>
                    <h3 class="mb-0 fw-bold text-warning">3</h3>
                    <small class="text-muted" style="font-size: 0.75rem;">Not Started</small>
                </div>
            </div>
        </div>
    </div>

    <!-- Main Grid: Left Table & Right Side Widgets -->
    <div class="row g-4 mb-4">
        <!-- Left: CNC Plan List (8 cols) -->
        <div class="col-lg-8">
            <div class="card border-0 shadow-sm rounded-4 h-100">
                <div class="card-body p-4">
                    <!-- Table Header Controls -->
                    <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">
                        <h5 class="fw-bold mb-0">CNC Plan List</h5>
                        <div class="d-flex gap-2">
                            <div class="dropdown">
                                <button class="btn btn-white bg-white border dropdown-toggle rounded-3 px-3 py-1 shadow-sm text-secondary" style="font-size: 0.85rem;" type="button" data-bs-toggle="dropdown">
                                    <i class="bi bi-funnel me-1"></i> All Status
                                </button>
                                <ul class="dropdown-menu">
                                    <li><a class="dropdown-item" href="#">All Status</a></li>
                                    <li><a class="dropdown-item" href="#">Completed</a></li>
                                    <li><a class="dropdown-item" href="#">In Progress</a></li>
                                    <li><a class="dropdown-item" href="#">Pending</a></li>
                                    <li><a class="dropdown-item" href="#">Not Started</a></li>
                                </ul>
                            </div>
                            <div class="btn btn-white bg-white border rounded-3 px-3 py-1 shadow-sm text-secondary" style="font-size: 0.85rem;">
                                <i class="bi bi-calendar-event me-1"></i> May 25 - Jun 08,2026
                            </div>
                        </div>
                    </div>

                    <!-- Table -->
                    <div class="table-responsive">
                        <table class="table align-middle mb-0" style="font-size: 0.85rem;">
                            <thead style="background-color: #eef2f6; color: #475569;">
                                <tr>
                                    <th class="py-2 px-3 fw-semibold">Plan ID</th>
                                    <th class="py-2 px-2 fw-semibold">Part/Job Name</th>
                                    <th class="py-2 px-2 fw-semibold">Machine</th>
                                    <th class="py-2 px-2 fw-semibold">Material</th>
                                    <th class="py-2 px-2 fw-semibold">Quantity</th>
                                    <th class="py-2 px-2 fw-semibold">Start Date</th>
                                    <th class="py-2 px-2 fw-semibold">Due Date</th>
                                    <th class="py-2 px-2 fw-semibold">Status</th>
                                    <th class="py-2 px-2 text-center"></th>
                                </tr>
                            </thead>
                            <tbody>
                                <!-- Row 1 -->
                                <tr>
                                    <td class="py-3 px-3"><a href="#" class="text-primary text-decoration-none fw-semibold">PLAN-2401</a></td>
                                    <td class="py-3 px-2 fw-semibold">Gear Housing</td>
                                    <td class="py-3 px-2 text-muted">CNC-01</td>
                                    <td class="py-3 px-2 text-muted">Aluminum 6061</td>
                                    <td class="py-3 px-2">50</td>
                                    <td class="py-3 px-2 text-muted">25 May 2026</td>
                                    <td class="py-3 px-2 text-muted">28 May 2026</td>
                                    <td class="py-3 px-2">
                                        <span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #dcfce7; color: #16a34a;">Completed</span>
                                    </td>
                                    <td class="py-3 px-2 text-center text-muted"><i class="bi bi-three-dots-vertical"></i></td>
                                </tr>

                                <!-- Row 2 -->
                                <tr>
                                    <td class="py-3 px-3"><a href="#" class="text-primary text-decoration-none fw-semibold">PLAN-2402</a></td>
                                    <td class="py-3 px-2 fw-semibold">Shaft Holder</td>
                                    <td class="py-3 px-2 text-muted">CNC-02</td>
                                    <td class="py-3 px-2 text-muted">Steel 1045</td>
                                    <td class="py-3 px-2">30</td>
                                    <td class="py-3 px-2 text-muted">26 May 2026</td>
                                    <td class="py-3 px-2 text-muted">30 May 2026</td>
                                    <td class="py-3 px-2">
                                        <span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #dbeafe; color: #2563eb;">In Progress</span>
                                    </td>
                                    <td class="py-3 px-2 text-center text-muted"><i class="bi bi-three-dots-vertical"></i></td>
                                </tr>

                                <!-- Row 3 -->
                                <tr>
                                    <td class="py-3 px-3"><a href="#" class="text-primary text-decoration-none fw-semibold">PLAN-2403</a></td>
                                    <td class="py-3 px-2 fw-semibold">Valve Block</td>
                                    <td class="py-3 px-2 text-muted">CNC-03</td>
                                    <td class="py-3 px-2 text-muted">Cast Iron</td>
                                    <td class="py-3 px-2">20</td>
                                    <td class="py-3 px-2 text-muted">27 May 2026</td>
                                    <td class="py-3 px-2 text-muted">31 May 2026</td>
                                    <td class="py-3 px-2">
                                        <span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #dbeafe; color: #2563eb;">In Progress</span>
                                    </td>
                                    <td class="py-3 px-2 text-center text-muted"><i class="bi bi-three-dots-vertical"></i></td>
                                </tr>

                                <!-- Row 4 -->
                                <tr>
                                    <td class="py-3 px-3"><a href="#" class="text-primary text-decoration-none fw-semibold">PLAN-2404</a></td>
                                    <td class="py-3 px-2 fw-semibold">Motor Bracket</td>
                                    <td class="py-3 px-2 text-muted">CNC-01</td>
                                    <td class="py-3 px-2 text-muted">Aluminum 6061</td>
                                    <td class="py-3 px-2">40</td>
                                    <td class="py-3 px-2 text-muted">28 May 2026</td>
                                    <td class="py-3 px-2 text-muted">02 Jun 2026</td>
                                    <td class="py-3 px-2">
                                        <span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #fef3c7; color: #d97706;">Pending</span>
                                    </td>
                                    <td class="py-3 px-2 text-center text-muted"><i class="bi bi-three-dots-vertical"></i></td>
                                </tr>

                                <!-- Row 5 -->
                                <tr>
                                    <td class="py-3 px-3"><a href="#" class="text-primary text-decoration-none fw-semibold">PLAN-2405</a></td>
                                    <td class="py-3 px-2 fw-semibold">End Plate</td>
                                    <td class="py-3 px-2 text-muted">CNC-02</td>
                                    <td class="py-3 px-2 text-muted">Steel 1045</td>
                                    <td class="py-3 px-2">25</td>
                                    <td class="py-3 px-2 text-muted">29 May 2026</td>
                                    <td class="py-3 px-2 text-muted">03 Jun 2026</td>
                                    <td class="py-3 px-2">
                                        <span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #e2e8f0; color: #64748b;">Not Started</span>
                                    </td>
                                    <td class="py-3 px-2 text-center text-muted"><i class="bi bi-three-dots-vertical"></i></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>

                    <!-- Pagination -->
                    <div class="d-flex justify-content-between align-items-center mt-3 pt-2 border-top">
                        <span class="text-muted" style="font-size: 0.8rem;">Showing 1 to 6 of 48 entries</span>
                        <nav aria-label="Page navigation">
                            <ul class="pagination pagination-sm mb-0">
                                <li class="page-item disabled"><a class="page-link" href="#"><i class="bi bi-chevron-left"></i></a></li>
                                <li class="page-item active"><a class="page-link" href="#">1</a></li>
                                <li class="page-item"><a class="page-link" href="#">2</a></li>
                                <li class="page-item disabled"><span class="page-link">...</span></li>
                                <li class="page-item"><a class="page-link" href="#">8</a></li>
                                <li class="page-item"><a class="page-link" href="#"><i class="bi bi-chevron-right"></i></a></li>
                            </ul>
                        </nav>
                    </div>
                </div>
            </div>
        </div>

        <!-- Right Side Widgets (4 cols) -->
        <div class="col-lg-4 d-flex flex-column gap-3">
            <!-- Schedule Overview Calendar Card -->
            <div class="card border-0 shadow-sm rounded-4 p-3">
                <div class="d-flex justify-content-between align-items-center mb-2">
                    <span class="fw-bold" style="font-size: 0.9rem;"><i class="bi bi-calendar3 me-1"></i> Schedule Overview</span>
                    <span class="fw-semibold text-primary" style="font-size: 0.85rem;">June 2026</span>
                </div>
                <div class="d-flex justify-content-between text-muted fw-semibold mb-2" style="font-size: 0.75rem;">
                    <div style="width: 14%; text-align: center;">Sun</div>
                    <div style="width: 14%; text-align: center;">Mon</div>
                    <div style="width: 14%; text-align: center;">Tue</div>
                    <div style="width: 14%; text-align: center;">Wed</div>
                    <div style="width: 14%; text-align: center;">Thu</div>
                    <div style="width: 14%; text-align: center;">Fri</div>
                    <div style="width: 14%; text-align: center;">Sat</div>
                </div>
                <div class="d-flex flex-wrap text-secondary" style="font-size: 0.75rem; row-gap: 6px;">
                    <div style="width: 14%; text-align: center;" class="py-1">1</div>
                    <div style="width: 14%; text-align: center;" class="py-1">2</div>
                    <div style="width: 14%; text-align: center;" class="py-1">3</div>
                    <div style="width: 14%; text-align: center;" class="py-1">4</div>
                    <div style="width: 14%; text-align: center;" class="py-1">5</div>
                    <div style="width: 14%; text-align: center;" class="py-1">6</div>
                    <div style="width: 14%; text-align: center;" class="py-1">7</div>

                    <div style="width: 14%; text-align: center;" class="py-1">8</div>
                    <div style="width: 14%; text-align: center;" class="py-1">9</div>
                    <div style="width: 14%; text-align: center;" class="py-1">10</div>
                    <div style="width: 14%; text-align: center;" class="py-1">11</div>
                    <div style="width: 14%; text-align: center;" class="py-1">12</div>
                    <div style="width: 14%; text-align: center;" class="py-1">13</div>
                    <div style="width: 14%; text-align: center;" class="py-1">14</div>

                    <div style="width: 14%; text-align: center;" class="py-1">15</div>
                    <div style="width: 14%; text-align: center;" class="py-1">17</div>
                    <div style="width: 14%; text-align: center;" class="py-1">18</div>
                    <div style="width: 14%; text-align: center;" class="py-1">19</div>
                    <div style="width: 14%; text-align: center;" class="py-1">20</div>
                    <div style="width: 14%; text-align: center;" class="py-1">21</div>
                    <div style="width: 14%; text-align: center;" class="py-1">22</div>

                    <div style="width: 14%; text-align: center;" class="py-1">23</div>
                    <div style="width: 14%; text-align: center;" class="py-1">24</div>
                    <div style="width: 14%; text-align: center;" class="py-1">25</div>
                    <div style="width: 14%; text-align: center;" class="py-1">26</div>
                    <div style="width: 14%; text-align: center;" class="py-1">27</div>
                    <div style="width: 14%; text-align: center;" class="py-1">28</div>
                    <div style="width: 14%; text-align: center;" class="py-1">29</div>

                    <div style="width: 14%; text-align: center;" class="py-1">30</div>
                    <div style="width: 14%; text-align: center;" class="py-1">31</div>
                </div>
            </div>

            <!-- Quick Status Card -->
            <div class="card border-0 shadow-sm rounded-4 p-3">
                <h6 class="fw-bold mb-3" style="font-size: 0.9rem;"><i class="bi bi-sliders me-1"></i> Quick Status</h6>
                <!-- Machine Utilization -->
                <div class="mb-2">
                    <div class="d-flex justify-content-between text-muted" style="font-size: 0.78rem;">
                        <span>Machine Utilization</span>
                        <span class="fw-bold text-dark">78%</span>
                    </div>
                    <div class="progress" style="height: 6px;">
                        <div class="progress-bar bg-primary" role="progressbar" style="width: 78%;" aria-valuenow="78" aria-valuemin="0" aria-valuemax="100"></div>
                    </div>
                </div>
                <!-- Planned Jobs -->
                <div class="mb-2">
                    <div class="d-flex justify-content-between text-muted" style="font-size: 0.78rem;">
                        <span>Planned Jobs</span>
                        <span class="fw-bold text-dark">18/24</span>
                    </div>
                    <div class="progress" style="height: 6px;">
                        <div class="progress-bar bg-success" role="progressbar" style="width: 75%;" aria-valuenow="75" aria-valuemin="0" aria-valuemax="100"></div>
                    </div>
                </div>
                <!-- On-Time Completion -->
                <div class="mb-2">
                    <div class="d-flex justify-content-between text-muted" style="font-size: 0.78rem;">
                        <span>On - Time Completion</span>
                        <span class="fw-bold text-dark">85%</span>
                    </div>
                    <div class="progress" style="height: 6px;">
                        <div class="progress-bar" role="progressbar" style="width: 85%; background-color: #9333ea;" aria-valuenow="85" aria-valuemin="0" aria-valuemax="100"></div>
                    </div>
                </div>
                <!-- Overdue Jobs -->
                <div class="mb-1">
                    <div class="d-flex justify-content-between text-muted" style="font-size: 0.78rem;">
                        <span>Overdue Jobs</span>
                        <span class="fw-bold text-danger">2</span>
                    </div>
                    <div class="progress" style="height: 6px;">
                        <div class="progress-bar bg-danger" role="progressbar" style="width: 15%;" aria-valuenow="15" aria-valuemin="0" aria-valuemax="100"></div>
                    </div>
                </div>
            </div>

            <!-- Upcoming Plan Card -->
            <div class="card border-0 shadow-sm rounded-4 p-3" style="background-color: #eff6ff; border: 1px solid #bfdbfe !important;">
                <div class="d-flex align-items-center mb-1">
                    <i class="bi bi-clock-history text-primary me-2"></i>
                    <span class="fw-bold text-primary" style="font-size: 0.88rem;">Upcoming Plan</span>
                </div>
                <div class="fw-semibold text-dark" style="font-size: 0.82rem;">Shaft Holder (PLAN - 2402)</div>
                <div class="text-muted mb-2" style="font-size: 0.75rem;">CNC-02 | 30 May 2026</div>
                <a href="#" class="text-primary text-decoration-none fw-semibold" style="font-size: 0.78rem;">View Details &rarr;</a>
            </div>
        </div>
    </div>

    <!-- Bottom Full Width Action Button -->
    <div class="d-grid mt-2 mb-4">
        <a href="~/CNCPlanning/AddCNCPlan" runat="server" class="btn btn-primary py-2 rounded-3 fw-bold d-flex justify-content-center align-items-center gap-2" style="background-color: #4379ee; border-color: #4379ee;">
            <i class="bi bi-plus-lg fs-5"></i> New Plan
        </a>
    </div>
</asp:Content>
