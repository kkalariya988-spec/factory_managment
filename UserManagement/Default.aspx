<%@ Page Title="User Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="factorymanagment.UserManagement.Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">User Management</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Manage and control system users and their access</div>
        </div>
        <div class="d-flex align-items-center gap-3">
            <div class="d-flex align-items-center bg-white px-3 py-2 rounded-pill shadow-sm">
                <div class="bg-primary bg-opacity-10 text-primary rounded-circle d-flex justify-content-center align-items-center me-2" style="width: 30px; height: 30px;">
                    <i class="bi bi-person-fill"></i>
                </div>
                <span class="fw-semibold" style="font-size: 0.9rem;">Admin <i class="bi bi-chevron-down ms-1" style="font-size: 0.7rem;"></i></span>
            </div>
        </div>
    </div>

    <!-- Top Search & Filter Bar -->
    <div class="row mb-4">
        <div class="col-md-8 col-lg-6">
            <div class="d-flex align-items-center gap-2">
                <div class="input-group bg-white rounded-3 shadow-sm border px-2 py-1 flex-grow-1">
                    <span class="input-group-text bg-transparent border-0 text-muted ps-1">
                        <i class="bi bi-search"></i>
                    </span>
                    <input type="text" class="form-control border-0 shadow-none bg-transparent" placeholder="Search users , roles or permission" style="font-size: 0.9rem;" />
                </div>
                <button type="button" class="btn btn-white bg-white border shadow-sm rounded-3 px-3 py-2 text-muted" title="Filter">
                    <i class="bi bi-sliders"></i>
                </button>
            </div>
        </div>
    </div>

    <!-- Top Metric Cards (4 Columns) -->
    <div class="row mb-4 g-3 row-cols-1 row-cols-md-4">
        <!-- Total Users -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #dbeafe; color: #2563eb; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-people-fill"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold" style="color: #1e3a8a;">48</h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Total Users</div>
                </div>
            </div>
        </div>
        <!-- Active Users -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #dcfce7; color: #16a34a; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-check-circle-fill"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold" style="color: #15803d;">42</h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Active Users</div>
                </div>
            </div>
        </div>
        <!-- Pending -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #fef3c7; color: #d97706; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-clock-fill"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold" style="color: #b45309;">3</h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Pending</div>
                </div>
            </div>
        </div>
        <!-- Total Users / Inactive -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #fee2e2; color: #dc2626; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-x-circle-fill"></i>
                </div>
                <div>
                    <h3 class="mb-0 fw-bold" style="color: #b91c1c;">3</h3>
                    <div class="text-muted fw-semibold" style="font-size: 0.8rem;">Inactive Users</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Filter Buttons (Tabs) -->
    <div class="d-flex align-items-center gap-3 mb-4">
        <button type="button" class="btn btn-primary px-4 py-2 rounded-3 fw-medium" style="background-color: #4379ee; border-color: #4379ee;">All Users</button>
        <button type="button" class="btn btn-white bg-white border px-4 py-2 rounded-3 fw-medium text-secondary shadow-sm">Admin</button>
        <button type="button" class="btn btn-white bg-white border px-4 py-2 rounded-3 fw-medium text-secondary shadow-sm">Manager</button>
        <button type="button" class="btn btn-white bg-white border px-4 py-2 rounded-3 fw-medium text-secondary shadow-sm">Operator</button>
    </div>

    <!-- Users Table Card -->
    <div class="card border-0 shadow-sm rounded-4 mb-4">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table align-middle mb-0" style="font-size: 0.9rem;">
                    <thead style="background-color: #fafbfc; color: #64748b; font-size: 0.85rem; border-bottom: 1px solid #f1f5f9;">
                        <tr>
                            <th class="ps-4 py-3 fw-semibold" style="width: 40%;">User</th>
                            <th class="py-3 fw-semibold text-center" style="width: 25%;">Role</th>
                            <th class="py-3 fw-semibold text-center" style="width: 20%;">Status</th>
                            <th class="pe-4 py-3 fw-semibold text-end" style="width: 15%;">Actions</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y">
                        <!-- User 1 -->
                        <tr>
                            <td class="ps-4 py-3">
                                <div class="d-flex align-items-center">
                                    <div class="rounded-circle border d-flex justify-content-center align-items-center me-3" style="width: 48px; height: 48px; background-color: #e0f2fe; color: #0284c7; flex-shrink: 0; font-size: 1.3rem;">
                                        <i class="bi bi-person"></i>
                                    </div>
                                    <div>
                                        <div class="fw-bold text-dark">Khushi Patel</div>
                                        <div class="text-muted" style="font-size: 0.78rem;">ID : USER - 001</div>
                                        <div class="text-muted" style="font-size: 0.78rem;"><i class="bi bi-envelope me-1 text-primary"></i> khushi.patel@factory.com</div>
                                        <div class="text-muted" style="font-size: 0.78rem;"><i class="bi bi-telephone me-1"></i> +91 9876543210</div>
                                    </div>
                                </div>
                            </td>
                            <td class="text-center py-3">
                                <span class="badge rounded-pill fw-semibold px-3 py-2" style="background-color: #e0e7ff; color: #4338ca; font-size: 0.82rem; border: 1px solid #c7d2fe;">
                                    <span class="d-inline-block rounded-circle me-1" style="width: 6px; height: 6px; background-color: #4338ca;"></span>
                                    Production Manager
                                </span>
                            </td>
                            <td class="text-center py-3">
                                <span class="badge rounded-pill fw-semibold px-3 py-2" style="background-color: #dcfce7; color: #15803d; font-size: 0.82rem; border: 1px solid #bbf7d0;">
                                    <span class="d-inline-block rounded-circle me-1" style="width: 6px; height: 6px; background-color: #16a34a;"></span>
                                    Active
                                </span>
                            </td>
                            <td class="pe-4 text-end py-3">
                                <div class="d-flex justify-content-end gap-2">
                                    <button type="button" class="btn btn-sm btn-outline-primary rounded-2 px-2 py-1" title="Edit">
                                        <i class="bi bi-pencil"></i>
                                    </button>
                                    <button type="button" class="btn btn-sm btn-outline-danger rounded-2 px-2 py-1" title="Delete">
                                        <i class="bi bi-trash"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>

                        <!-- User 2 -->
                        <tr>
                            <td class="ps-4 py-3">
                                <div class="d-flex align-items-center">
                                    <div class="rounded-circle border d-flex justify-content-center align-items-center me-3" style="width: 48px; height: 48px; background-color: #e0f2fe; color: #0284c7; flex-shrink: 0; font-size: 1.3rem;">
                                        <i class="bi bi-person"></i>
                                    </div>
                                    <div>
                                        <div class="fw-bold text-dark">Kumkum Gadhiya</div>
                                        <div class="text-muted" style="font-size: 0.78rem;">ID : USER - 002</div>
                                        <div class="text-muted" style="font-size: 0.78rem;"><i class="bi bi-envelope me-1 text-primary"></i> kumkum.g@factory.com</div>
                                        <div class="text-muted" style="font-size: 0.78rem;"><i class="bi bi-telephone me-1"></i> +91 7418529630</div>
                                    </div>
                                </div>
                            </td>
                            <td class="text-center py-3">
                                <span class="badge rounded-pill fw-semibold px-3 py-2" style="background-color: #e0e7ff; color: #4338ca; font-size: 0.82rem; border: 1px solid #c7d2fe;">
                                    <span class="d-inline-block rounded-circle me-1" style="width: 6px; height: 6px; background-color: #4338ca;"></span>
                                    Material Manager
                                </span>
                            </td>
                            <td class="text-center py-3">
                                <span class="badge rounded-pill fw-semibold px-3 py-2" style="background-color: #dcfce7; color: #15803d; font-size: 0.82rem; border: 1px solid #bbf7d0;">
                                    <span class="d-inline-block rounded-circle me-1" style="width: 6px; height: 6px; background-color: #16a34a;"></span>
                                    Active
                                </span>
                            </td>
                            <td class="pe-4 text-end py-3">
                                <div class="d-flex justify-content-end gap-2">
                                    <button type="button" class="btn btn-sm btn-outline-primary rounded-2 px-2 py-1" title="Edit">
                                        <i class="bi bi-pencil"></i>
                                    </button>
                                    <button type="button" class="btn btn-sm btn-outline-danger rounded-2 px-2 py-1" title="Delete">
                                        <i class="bi bi-trash"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>

                        <!-- User 3 -->
                        <tr>
                            <td class="ps-4 py-3">
                                <div class="d-flex align-items-center">
                                    <div class="rounded-circle border d-flex justify-content-center align-items-center me-3" style="width: 48px; height: 48px; background-color: #ede9fe; color: #7c3aed; flex-shrink: 0; font-size: 1.3rem;">
                                        <i class="bi bi-person"></i>
                                    </div>
                                    <div>
                                        <div class="fw-bold text-dark">Rahul Verma</div>
                                        <div class="text-muted" style="font-size: 0.78rem;">ID : USER - 003</div>
                                        <div class="text-muted" style="font-size: 0.78rem;"><i class="bi bi-envelope me-1 text-primary"></i> rahul.v@factory.com</div>
                                        <div class="text-muted" style="font-size: 0.78rem;"><i class="bi bi-telephone me-1"></i> +91 9123456780</div>
                                    </div>
                                </div>
                            </td>
                            <td class="text-center py-3">
                                <span class="badge rounded-pill fw-semibold px-3 py-2" style="background-color: #f3e8ff; color: #6b21a8; font-size: 0.82rem; border: 1px solid #e9d5ff;">
                                    <span class="d-inline-block rounded-circle me-1" style="width: 6px; height: 6px; background-color: #6b21a8;"></span>
                                    CNC Operator
                                </span>
                            </td>
                            <td class="text-center py-3">
                                <span class="badge rounded-pill fw-semibold px-3 py-2" style="background-color: #fef3c7; color: #b45309; font-size: 0.82rem; border: 1px solid #fde68a;">
                                    <span class="d-inline-block rounded-circle me-1" style="width: 6px; height: 6px; background-color: #d97706;"></span>
                                    Pending
                                </span>
                            </td>
                            <td class="pe-4 text-end py-3">
                                <div class="d-flex justify-content-end gap-2">
                                    <button type="button" class="btn btn-sm btn-outline-primary rounded-2 px-2 py-1" title="Edit">
                                        <i class="bi bi-pencil"></i>
                                    </button>
                                    <button type="button" class="btn btn-sm btn-outline-danger rounded-2 px-2 py-1" title="Delete">
                                        <i class="bi bi-trash"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>

                        <!-- User 4 -->
                        <tr>
                            <td class="ps-4 py-3">
                                <div class="d-flex align-items-center">
                                    <div class="rounded-circle border d-flex justify-content-center align-items-center me-3" style="width: 48px; height: 48px; background-color: #fee2e2; color: #dc2626; flex-shrink: 0; font-size: 1.3rem;">
                                        <i class="bi bi-person"></i>
                                    </div>
                                    <div>
                                        <div class="fw-bold text-dark">Sanjay Mehta</div>
                                        <div class="text-muted" style="font-size: 0.78rem;">ID : USER - 004</div>
                                        <div class="text-muted" style="font-size: 0.78rem;"><i class="bi bi-envelope me-1 text-primary"></i> sanjay.m@factory.com</div>
                                        <div class="text-muted" style="font-size: 0.78rem;"><i class="bi bi-telephone me-1"></i> +91 9988776655</div>
                                    </div>
                                </div>
                            </td>
                            <td class="text-center py-3">
                                <span class="badge rounded-pill fw-semibold px-3 py-2" style="background-color: #e0f2fe; color: #0369a1; font-size: 0.82rem; border: 1px solid #bae6fd;">
                                    <span class="d-inline-block rounded-circle me-1" style="width: 6px; height: 6px; background-color: #0284c7;"></span>
                                    Quality Inspector
                                </span>
                            </td>
                            <td class="text-center py-3">
                                <span class="badge rounded-pill fw-semibold px-3 py-2" style="background-color: #fee2e2; color: #b91c1c; font-size: 0.82rem; border: 1px solid #fecaca;">
                                    <span class="d-inline-block rounded-circle me-1" style="width: 6px; height: 6px; background-color: #dc2626;"></span>
                                    Inactive
                                </span>
                            </td>
                            <td class="pe-4 text-end py-3">
                                <div class="d-flex justify-content-end gap-2">
                                    <button type="button" class="btn btn-sm btn-outline-primary rounded-2 px-2 py-1" title="Edit">
                                        <i class="bi bi-pencil"></i>
                                    </button>
                                    <button type="button" class="btn btn-sm btn-outline-danger rounded-2 px-2 py-1" title="Delete">
                                        <i class="bi bi-trash"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
        <!-- Card Footer Pagination -->
        <div class="card-footer bg-white border-0 py-3 px-4 d-flex justify-content-between align-items-center">
            <span class="text-muted" style="font-size: 0.82rem;">Showing 1 to 10 of 48 users</span>
            <nav aria-label="Table pagination">
                <ul class="pagination pagination-sm mb-0">
                    <li class="page-item disabled"><a class="page-link" href="#"><i class="bi bi-chevron-left"></i></a></li>
                    <li class="page-item active"><a class="page-link" href="#">1</a></li>
                    <li class="page-item"><a class="page-link" href="#">2</a></li>
                    <li class="page-item"><a class="page-link" href="#">3</a></li>
                    <li class="page-item"><a class="page-link" href="#">4</a></li>
                    <li class="page-item"><a class="page-link" href="#">5</a></li>
                    <li class="page-item"><a class="page-link" href="#"><i class="bi bi-chevron-right"></i></a></li>
                </ul>
            </nav>
        </div>
    </div>
</asp:Content>
