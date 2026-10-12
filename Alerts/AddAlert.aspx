<%@ Page Title="Add Alert" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div class="d-flex align-items-center gap-3">
            <a href="~/Alerts" runat="server" class="btn btn-light bg-white border shadow-sm rounded-circle p-2 text-dark d-flex align-items-center justify-content-center" style="width: 40px; height: 40px;">
                <i class="bi bi-chevron-left fs-5"></i>
            </a>
            <div>
                <h4 class="mb-0 fw-bold">Add New Alert</h4>
                <div class="text-muted" style="font-size: 0.85rem;">Create an alert to monitor important factory events</div>
            </div>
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

    <!-- Form Container -->
    <div class="card border-0 shadow-sm rounded-4 p-4 mb-4">
        <!-- Section 1: Alert Information -->
        <div class="mb-4">
            <div class="d-flex align-items-center gap-2 mb-3">
                <i class="bi bi-exclamation-triangle-fill text-warning fs-5"></i>
                <h6 class="fw-bold mb-0">Alert Information</h6>
            </div>
            <div class="row g-3">
                <div class="col-md-4">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">Alert Name</label>
                    <input type="text" class="form-control" placeholder="Enter alert name" style="font-size: 0.85rem;" />
                </div>
                <div class="col-md-4">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">Alert Category</label>
                    <select class="form-select" style="font-size: 0.85rem;">
                        <option selected disabled>Select category</option>
                        <option>Critical</option>
                        <option>Inventory</option>
                        <option>Maintenance</option>
                        <option>System</option>
                    </select>
                </div>
                <div class="col-md-4">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">Severity</label>
                    <select class="form-select" style="font-size: 0.85rem;">
                        <option selected disabled>Select severity</option>
                        <option>High</option>
                        <option>Medium</option>
                        <option>Low</option>
                    </select>
                </div>
                <div class="col-12">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">Description</label>
                    <textarea class="form-control" rows="3" placeholder="Enter alert description" style="font-size: 0.85rem;"></textarea>
                    <div class="text-end text-muted mt-1" style="font-size: 0.7rem;">0 / 250</div>
                </div>
            </div>
        </div>

        <hr class="my-4 text-muted opacity-25" />

        <!-- Section 2: Trigger Conditions -->
        <div class="mb-4">
            <div class="d-flex align-items-center gap-2 mb-3">
                <i class="bi bi-sliders text-primary fs-5"></i>
                <h6 class="fw-bold mb-0">Trigger Conditions</h6>
            </div>
            <div class="row g-3">
                <div class="col-md-4">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">Machine / Area</label>
                    <input type="text" class="form-control" placeholder="Enter machine or area" style="font-size: 0.85rem;" />
                </div>
                <div class="col-md-4">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">Condition</label>
                    <input type="text" class="form-control" placeholder="Enter condition" style="font-size: 0.85rem;" />
                </div>
                <div class="col-md-4">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">Value</label>
                    <input type="text" class="form-control" placeholder="Enter value" style="font-size: 0.85rem;" />
                </div>
                <div class="col-12">
                    <small class="text-muted" style="font-size: 0.75rem;"><strong>Example:</strong> Machine Temperature > 85 °C</small>
                </div>
            </div>
        </div>

        <hr class="my-4 text-muted opacity-25" />

        <!-- Section 3: Notification Settings -->
        <div class="mb-4">
            <div class="d-flex align-items-center gap-2 mb-3">
                <i class="bi bi-bell text-primary fs-5"></i>
                <h6 class="fw-bold mb-0">Notification Settings</h6>
            </div>
            <div class="row g-3">
                <div class="col-12">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">Notify Users</label>
                    <input type="text" class="form-control" placeholder="Select users or roles to notify" style="font-size: 0.85rem;" />
                </div>
                <div class="col-12">
                    <label class="form-label text-muted d-block" style="font-size: 0.8rem;">Notification Method</label>
                    <div class="d-flex align-items-center gap-4 flex-wrap">
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="methodDashboard" checked />
                            <label class="form-check-label text-secondary" for="methodDashboard" style="font-size: 0.85rem;">Dashboard</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="methodEmail" />
                            <label class="form-check-label text-secondary" for="methodEmail" style="font-size: 0.85rem;">Email</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="methodSMS" />
                            <label class="form-check-label text-secondary" for="methodSMS" style="font-size: 0.85rem;">SMS</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="methodPush" />
                            <label class="form-check-label text-secondary" for="methodPush" style="font-size: 0.85rem;">Push Notification</label>
                        </div>
                    </div>
                </div>
                <div class="col-12 mt-3">
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" id="activeImmediately" checked />
                        <label class="form-check-label text-dark fw-medium" for="activeImmediately" style="font-size: 0.85rem;">Active immediately after creation</label>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Bottom Full Width Submit Button -->
    <div class="d-grid mb-5">
        <button type="button" class="btn btn-primary py-2 rounded-3 fw-bold d-flex justify-content-center align-items-center gap-2" style="background-color: #4379ee; border-color: #4379ee;">
            <i class="bi bi-plus-lg fs-5"></i> Add New Alert
        </button>
    </div>
</asp:Content>
