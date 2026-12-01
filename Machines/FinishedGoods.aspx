<%@ Page Title="Finished Goods" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="FinishedGoods.aspx.cs" Inherits="factorymanagment.Machines.FinishedGoods" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header with Breadcrumbs, Search & Admin Profile -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold text-dark">Finished Goods</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Home &gt; Machines &gt; Finished Goods</div>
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

    <!-- 4 Top Cards matching Screenshot 2026-10-05 002251.png -->
    <div class="row mb-4 g-3 row-cols-1 row-cols-md-4">
        <!-- 12,800 Units Total Stock -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #dbeafe; color: #2563eb; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-box"></i>
                </div>
                <div>
                    <h4 class="mb-0 fw-bold text-primary">12,800 Units</h4>
                    <div class="text-muted fw-semibold" style="font-size: 0.78rem;">Total Stock</div>
                    <small class="text-muted" style="font-size: 0.72rem;">All finished goods</small>
                </div>
            </div>
        </div>
        <!-- 8,320 Units Available Stock -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #dcfce7; color: #16a34a; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-check-circle-fill"></i>
                </div>
                <div>
                    <h4 class="mb-0 fw-bold text-success">8,320 Units</h4>
                    <div class="text-muted fw-semibold" style="font-size: 0.78rem;">Available Stock</div>
                    <small class="text-muted" style="font-size: 0.72rem;">Ready to dispatch</small>
                </div>
            </div>
        </div>
        <!-- 2,150 Units Reserved -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #fef3c7; color: #d97706; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-cart-fill"></i>
                </div>
                <div>
                    <h4 class="mb-0 fw-bold text-warning">2,150 Units</h4>
                    <div class="text-muted fw-semibold" style="font-size: 0.78rem;">Reserved</div>
                    <small class="text-muted" style="font-size: 0.72rem;">Pending orders</small>
                </div>
            </div>
        </div>
        <!-- 1,980 Units Low Stock -->
        <div class="col">
            <div class="card border-0 shadow-sm rounded-4 h-100 p-3 d-flex flex-row align-items-center bg-white">
                <div class="rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 58px; height: 58px; background-color: #fee2e2; color: #ef4444; font-size: 1.6rem; flex-shrink: 0;">
                    <i class="bi bi-x-circle-fill"></i>
                </div>
                <div>
                    <h4 class="mb-0 fw-bold text-danger">1,980 Units</h4>
                    <div class="text-muted fw-semibold" style="font-size: 0.78rem;">Low Stock</div>
                    <small class="text-muted" style="font-size: 0.72rem;">Below Reorder Level</small>
                </div>
            </div>
        </div>
    </div>

    <!-- Filters Bar matching mockup -->
    <div class="row g-3 mb-4 align-items-center">
        <div class="col-md-3">
            <label class="form-label text-muted fw-semibold mb-1" style="font-size: 0.78rem;">Search Product</label>
            <div class="input-group bg-white rounded-3 border">
                <input type="text" class="form-control border-0" placeholder="Search by product name.." style="font-size: 0.85rem;" />
                <span class="input-group-text bg-white border-0 text-muted"><i class="bi bi-search"></i></span>
            </div>
        </div>
        <div class="col-md-3">
            <label class="form-label text-muted fw-semibold mb-1" style="font-size: 0.78rem;">Category</label>
            <select class="form-select bg-white border" style="font-size: 0.85rem;">
                <option selected>All Categories</option>
                <option>Mechanical</option>
                <option>Electrical</option>
                <option>Hydraulic</option>
            </select>
        </div>
        <div class="col-md-3">
            <label class="form-label text-muted fw-semibold mb-1" style="font-size: 0.78rem;">Batch</label>
            <select class="form-select bg-white border" style="font-size: 0.85rem;">
                <option selected>All Batches</option>
                <option>Batch-2026-001</option>
                <option>Batch-2026-002</option>
            </select>
        </div>
        <div class="col-md-3">
            <label class="form-label text-muted fw-semibold mb-1" style="font-size: 0.78rem;">Date Range</label>
            <div class="input-group bg-white rounded-3 border">
                <span class="input-group-text bg-white border-0 text-muted"><i class="bi bi-calendar3"></i></span>
                <input type="text" class="form-control border-0" value="06/08/2026 - 06/08/2026" style="font-size: 0.85rem;" />
            </div>
        </div>
    </div>

    <!-- Main Grid: Left Finished Good Inventory Table (8 cols) & Right Stock Overview Donut (4 cols) -->
    <div class="row g-4 mb-4">
        <!-- Left Table -->
        <div class="col-lg-8">
            <div class="card border-0 shadow-sm rounded-4 p-4 bg-white h-100">
                <h5 class="fw-bold mb-3 text-dark">Finished Good Inventory</h5>
                <div class="table-responsive">
                    <table class="table align-middle mb-0" style="font-size: 0.82rem;">
                        <thead style="background-color: #eef2f6; color: #475569;">
                            <tr>
                                <th class="py-2 px-2 fw-semibold">Product Name</th>
                                <th class="py-2 px-2 fw-semibold">Category</th>
                                <th class="py-2 px-2 fw-semibold">Batch no.</th>
                                <th class="py-2 px-2 fw-semibold">Mfg Date</th>
                                <th class="py-2 px-2 fw-semibold">Quantity</th>
                                <th class="py-2 px-2 fw-semibold text-center">Status</th>
                                <th class="py-2 px-1 text-center"></th>
                            </tr>
                        </thead>
                        <tbody>
                            <!-- Row 1 -->
                            <tr>
                                <td class="py-2 px-2">
                                    <div class="d-flex align-items-center gap-2">
                                        <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 28px; height: 28px; background-color: #dbeafe; color: #2563eb;">
                                            <i class="bi bi-box"></i>
                                        </div>
                                        <span class="fw-semibold text-dark">Gear Assembly</span>
                                    </div>
                                </td>
                                <td class="py-2 px-2 text-muted">Mechanical</td>
                                <td class="py-2 px-2 text-muted">Batch-2026-001</td>
                                <td class="py-2 px-2 text-muted">01 June 2026</td>
                                <td class="py-2 px-2 fw-semibold text-dark">1,250 units</td>
                                <td class="py-2 px-2 text-center"><span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #dcfce7; color: #16a34a;">Available</span></td>
                                <td class="py-2 px-1 text-center text-muted"><i class="bi bi-three-dots-vertical"></i></td>
                            </tr>
                            <!-- Row 2 -->
                            <tr>
                                <td class="py-2 px-2">
                                    <div class="d-flex align-items-center gap-2">
                                        <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 28px; height: 28px; background-color: #dbeafe; color: #2563eb;">
                                            <i class="bi bi-box"></i>
                                        </div>
                                        <span class="fw-semibold text-dark">Motor Housing</span>
                                    </div>
                                </td>
                                <td class="py-2 px-2 text-muted">Mechanical</td>
                                <td class="py-2 px-2 text-muted">Batch-2026-002</td>
                                <td class="py-2 px-2 text-muted">02 June 2026</td>
                                <td class="py-2 px-2 fw-semibold text-dark">980 units</td>
                                <td class="py-2 px-2 text-center"><span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #dcfce7; color: #16a34a;">Available</span></td>
                                <td class="py-2 px-1 text-center text-muted"><i class="bi bi-three-dots-vertical"></i></td>
                            </tr>
                            <!-- Row 3 -->
                            <tr>
                                <td class="py-2 px-2">
                                    <div class="d-flex align-items-center gap-2">
                                        <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 28px; height: 28px; background-color: #dbeafe; color: #2563eb;">
                                            <i class="bi bi-box"></i>
                                        </div>
                                        <span class="fw-semibold text-dark">Control Panel</span>
                                    </div>
                                </td>
                                <td class="py-2 px-2 text-muted">Electrical</td>
                                <td class="py-2 px-2 text-muted">Batch-2026-003</td>
                                <td class="py-2 px-2 text-muted">03 June 2026</td>
                                <td class="py-2 px-2 fw-semibold text-dark">705 units</td>
                                <td class="py-2 px-2 text-center"><span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #fef3c7; color: #d97706;">Reserved</span></td>
                                <td class="py-2 px-1 text-center text-muted"><i class="bi bi-three-dots-vertical"></i></td>
                            </tr>
                            <!-- Row 4 -->
                            <tr>
                                <td class="py-2 px-2">
                                    <div class="d-flex align-items-center gap-2">
                                        <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 28px; height: 28px; background-color: #dbeafe; color: #2563eb;">
                                            <i class="bi bi-box"></i>
                                        </div>
                                        <span class="fw-semibold text-dark">Hydraulic Pump</span>
                                    </div>
                                </td>
                                <td class="py-2 px-2 text-muted">Hydraulic</td>
                                <td class="py-2 px-2 text-muted">Batch-2026-004</td>
                                <td class="py-2 px-2 text-muted">03 June 2026</td>
                                <td class="py-2 px-2 fw-semibold text-dark">600 units</td>
                                <td class="py-2 px-2 text-center"><span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #dcfce7; color: #16a34a;">Available</span></td>
                                <td class="py-2 px-1 text-center text-muted"><i class="bi bi-three-dots-vertical"></i></td>
                            </tr>
                            <!-- Row 5 -->
                            <tr>
                                <td class="py-2 px-2">
                                    <div class="d-flex align-items-center gap-2">
                                        <div class="rounded-3 d-flex justify-content-center align-items-center" style="width: 28px; height: 28px; background-color: #dbeafe; color: #2563eb;">
                                            <i class="bi bi-box"></i>
                                        </div>
                                        <span class="fw-semibold text-dark">Gear Assembly</span>
                                    </div>
                                </td>
                                <td class="py-2 px-2 text-muted">Mechanical</td>
                                <td class="py-2 px-2 text-muted">Batch-2026-005</td>
                                <td class="py-2 px-2 text-muted">04 June 2026</td>
                                <td class="py-2 px-2 fw-semibold text-dark">1,180 units</td>
                                <td class="py-2 px-2 text-center"><span class="badge rounded-pill fw-normal px-2 py-1" style="background-color: #fee2e2; color: #ef4444;">Low Stock</span></td>
                                <td class="py-2 px-1 text-center text-muted"><i class="bi bi-three-dots-vertical"></i></td>
                            </tr>
                        </tbody>
                    </table>
                </div>

                <!-- Pagination -->
                <div class="d-flex justify-content-between align-items-center mt-3 pt-3 border-top">
                    <span class="text-muted" style="font-size: 0.8rem;">Showing 1 to 10 of 40 products</span>
                    <nav aria-label="Page navigation">
                        <ul class="pagination pagination-sm mb-0">
                            <li class="page-item disabled"><a class="page-link" href="#"><i class="bi bi-chevron-left"></i></a></li>
                            <li class="page-item active"><a class="page-link" href="#">1</a></li>
                            <li class="page-item"><a class="page-link" href="#">2</a></li>
                            <li class="page-item"><a class="page-link" href="#">3</a></li>
                            <li class="page-item"><a class="page-link" href="#">4</a></li>
                            <li class="page-item"><a class="page-link" href="#"><i class="bi bi-chevron-right"></i></a></li>
                        </ul>
                    </nav>
                </div>
            </div>
        </div>

        <!-- Right Side: Stock Overview Donut & Low Stock Items -->
        <div class="col-lg-4 d-flex flex-column gap-3">
            <!-- Stock Overview Donut Card -->
            <div class="card border-0 shadow-sm rounded-4 p-4 bg-white">
                <h6 class="fw-bold mb-3 text-dark">Stock Overview</h6>
                <div class="d-flex align-items-center justify-content-center my-3">
                    <div class="position-relative d-flex justify-content-center align-items-center" style="width: 140px; height: 140px; border-radius: 50%; background: conic-gradient(#16a34a 0% 66.4%, #eab308 66.4% 82.2%, #ef4444 82.2% 100%);">
                        <div class="bg-white rounded-circle shadow-sm" style="width: 80px; height: 80px;"></div>
                    </div>
                </div>
                <div class="d-flex flex-column gap-2" style="font-size: 0.8rem;">
                    <div class="d-flex justify-content-between align-items-center">
                        <span><span class="rounded-circle d-inline-block me-2" style="width: 8px; height: 8px; background-color: #16a34a;"></span>Available</span>
                        <span class="text-muted">8,320 units (66.4%)</span>
                    </div>
                    <div class="d-flex justify-content-between align-items-center">
                        <span><span class="rounded-circle d-inline-block me-2" style="width: 8px; height: 8px; background-color: #eab308;"></span>Reserved</span>
                        <span class="text-muted">2,150 units (15.8%)</span>
                    </div>
                    <div class="d-flex justify-content-between align-items-center">
                        <span><span class="rounded-circle d-inline-block me-2" style="width: 8px; height: 8px; background-color: #ef4444;"></span>Low Stock</span>
                        <span class="text-muted">1,980 units (17.8%)</span>
                    </div>
                </div>
            </div>

            <!-- Low Stock Items Alert Card -->
            <div class="card border-0 shadow-sm rounded-4 p-4 bg-white">
                <h6 class="fw-bold mb-3 text-dark">Low Stock Items</h6>
                <div class="d-flex flex-column gap-3">
                    <div class="p-3 rounded-3 d-flex justify-content-between align-items-center" style="background-color: #fee2e2; border: 1px solid #fecaca;">
                        <div class="d-flex align-items-center gap-2">
                            <i class="bi bi-exclamation-triangle-fill text-danger fs-5"></i>
                            <div>
                                <div class="fw-bold text-dark" style="font-size: 0.85rem;">Gear Assembly</div>
                                <div class="text-muted" style="font-size: 0.72rem;">Reorder level : 300 Units</div>
                            </div>
                        </div>
                        <div class="fw-bold text-dark" style="font-size: 0.85rem;">1,180 Units</div>
                    </div>

                    <div class="p-3 rounded-3 d-flex justify-content-between align-items-center" style="background-color: #fee2e2; border: 1px solid #fecaca;">
                        <div class="d-flex align-items-center gap-2">
                            <i class="bi bi-exclamation-triangle-fill text-danger fs-5"></i>
                            <div>
                                <div class="fw-bold text-dark" style="font-size: 0.85rem;">Control Panel</div>
                                <div class="text-muted" style="font-size: 0.72rem;">Reorder level : 500 Units</div>
                            </div>
                        </div>
                        <div class="fw-bold text-dark" style="font-size: 0.85rem;">480 Units</div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Full Width Bottom Button: Back to Machine -->
    <div class="d-grid mb-4">
        <a href="~/Machines/Default.aspx" runat="server" class="btn btn-primary py-3 rounded-4 fw-bold fs-6 d-flex justify-content-center align-items-center gap-2 shadow-sm" style="background-color: #2563eb; border-color: #2563eb;">
            <i class="bi bi-arrow-left fs-5"></i> Back to Machine
        </a>
    </div>
</asp:Content>
