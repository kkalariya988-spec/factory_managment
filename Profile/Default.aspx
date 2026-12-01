<%@ Page Title="Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">Profile</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Manage your account information and preferences</div>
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

    <!-- Top Profile Banner Card -->
    <div class="card border-0 shadow-sm rounded-4 p-4 mb-4">
        <div class="d-flex justify-content-between align-items-center flex-wrap gap-3">
            <div class="d-flex align-items-center gap-4">
                <div class="position-relative">
                    <div class="rounded-circle border border-3 border-primary border-opacity-25 d-flex justify-content-center align-items-center" style="width: 80px; height: 80px; background-color: #eff6ff; color: #2563eb; font-size: 2.5rem;">
                        <i class="bi bi-person"></i>
                    </div>
                    <span class="position-absolute bottom-0 end-0 bg-success border border-white border-2 rounded-circle d-flex justify-content-center align-items-center text-white" style="width: 24px; height: 24px; font-size: 0.75rem;">
                        <i class="bi bi-check"></i>
                    </span>
                </div>
                <div>
                    <h4 class="fw-bold mb-1">Admin</h4>
                    <div class="text-muted" style="font-size: 0.85rem;">System Administrator</div>
                    <div class="text-muted" style="font-size: 0.85rem;">admin@factorymonitoring.com</div>
                    <span class="badge rounded-pill fw-normal px-3 py-1 mt-1" style="background-color: #eff6ff; color: #2563eb; font-size: 0.75rem;">Active</span>
                </div>
            </div>
            <div>
                <button type="button" id="editProfileBtn" class="btn btn-primary px-4 py-2 rounded-3 fw-semibold shadow-sm d-flex align-items-center gap-2" style="background-color: #2563eb; border-color: #2563eb; font-size: 0.85rem;">
                    <i class="bi bi-pencil-square"></i> Edit Profile
                </button>
            </div>
        </div>
    </div>

    <!-- Main Grid: Left Personal Information (8 cols) & Right Security / Preferences (4 cols) -->
    <div class="row g-4 mb-4">
        <!-- Left: Personal Information (8 cols) -->
        <div class="col-lg-8">
            <div class="card border-0 shadow-sm rounded-4 p-4 h-100">
                <div class="mb-4">
                    <h6 class="fw-bold mb-1">Personal Information</h6>
                    <small class="text-muted" style="font-size: 0.8rem;">Your basic account details</small>
                </div>
                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label text-muted" style="font-size: 0.8rem;">Full Name</label>
                        <input type="text" class="form-control profile-editable" value="Admin" readonly style="font-size: 0.85rem;" />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label text-muted" style="font-size: 0.8rem;">Username</label>
                        <input type="text" class="form-control profile-editable" value="admin" readonly style="font-size: 0.85rem;" />
                    </div>

                    <div class="col-md-6">
                        <label class="form-label text-muted" style="font-size: 0.8rem;">Email Address</label>
                        <input type="email" class="form-control profile-editable" value="admin@factorymonitoring.com" readonly style="font-size: 0.85rem;" />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label text-muted" style="font-size: 0.8rem;">Phone Number</label>
                        <input type="text" class="form-control profile-editable" value="+91 98765 43210" readonly style="font-size: 0.85rem;" />
                    </div>

                    <div class="col-md-6">
                        <label class="form-label text-muted" style="font-size: 0.8rem;">Role</label>
                        <input type="text" class="form-control bg-light" value="System Administrator" readonly style="font-size: 0.85rem;" />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label text-muted" style="font-size: 0.8rem;">Department</label>
                        <input type="text" class="form-control profile-editable" value="Operations" readonly style="font-size: 0.85rem;" />
                    </div>

                    <div class="col-md-6">
                        <label class="form-label text-muted" style="font-size: 0.8rem;">Employee ID</label>
                        <input type="text" class="form-control bg-light" value="FM-001" readonly style="font-size: 0.85rem;" />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label text-muted" style="font-size: 0.8rem;">Joined Date</label>
                        <input type="text" class="form-control bg-light" value="15 January 2026" readonly style="font-size: 0.85rem;" />
                    </div>
                </div>

                <hr class="my-4 text-muted opacity-25" />

                <!-- Account Status Section -->
                <div>
                    <h6 class="fw-bold mb-2" style="font-size: 0.85rem;">Account Status</h6>
                    <div class="d-flex align-items-center mb-1">
                        <span class="d-inline-block rounded-circle me-2" style="width: 8px; height: 8px; background-color: #10b981;"></span>
                        <span class="fw-medium text-dark" style="font-size: 0.82rem;">Account is active and verified</span>
                    </div>
                    <div class="text-muted" style="font-size: 0.75rem;">Last login: 08 June 2026, 10:32 AM</div>
                </div>
            </div>
        </div>

        <!-- Right: Security & Preferences (4 cols) -->
        <div class="col-lg-4 d-flex flex-column gap-4">
            <!-- Security Card -->
            <div class="card border-0 shadow-sm rounded-4 p-4">
                <div class="mb-3">
                    <h6 class="fw-bold mb-1">Security</h6>
                    <small class="text-muted" style="font-size: 0.8rem;">Protect your account</small>
                </div>

                <!-- Password Item -->
                <div class="p-3 bg-light rounded-3 mb-3 d-flex justify-content-between align-items-center">
                    <div>
                        <div class="fw-semibold text-dark" style="font-size: 0.82rem;">Password</div>
                        <small class="text-muted" style="font-size: 0.72rem;">Last changed 30 days ago</small>
                    </div>
                    <a href="#" class="text-primary text-decoration-none fw-semibold" style="font-size: 0.82rem;">Change</a>
                </div>

                <!-- 2FA Toggle Item -->
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <div class="fw-semibold text-dark" style="font-size: 0.82rem;">Two-Factor Authentication</div>
                        <small class="text-muted" style="font-size: 0.72rem;">Extra security is enabled</small>
                    </div>
                    <div class="form-check form-switch mb-0">
                        <input class="form-check-input" type="checkbox" role="switch" id="switch2fa" checked style="width: 2.2em; height: 1.2em;" />
                    </div>
                </div>
            </div>

            <!-- Preferences Card -->
            <div class="card border-0 shadow-sm rounded-4 p-4 flex-grow-1 d-flex flex-column justify-content-between">
                <div>
                    <div class="mb-3">
                        <h6 class="fw-bold mb-1">Preferences</h6>
                        <small class="text-muted" style="font-size: 0.8rem;">Customize your experience</small>
                    </div>

                    <!-- Email Notifications -->
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <div>
                            <div class="fw-semibold text-dark" style="font-size: 0.82rem;">Email Notifications</div>
                            <small class="text-muted" style="font-size: 0.72rem;">Receive important account updates</small>
                        </div>
                        <div class="form-check form-switch mb-0">
                            <input class="form-check-input" type="checkbox" role="switch" id="switchEmail" checked style="width: 2.2em; height: 1.2em;" />
                        </div>
                    </div>

                    <!-- Alert Notifications -->
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <div>
                            <div class="fw-semibold text-dark" style="font-size: 0.82rem;">Alert Notifications</div>
                            <small class="text-muted" style="font-size: 0.72rem;">Get notified about critical factory alerts</small>
                        </div>
                        <div class="form-check form-switch mb-0">
                            <input class="form-check-input" type="checkbox" role="switch" id="switchAlerts" checked style="width: 2.2em; height: 1.2em;" />
                        </div>
                    </div>
                </div>

                <!-- Language Selector -->
                <div class="d-flex justify-content-between align-items-center pt-3 border-top">
                    <span class="fw-semibold text-dark" style="font-size: 0.82rem;">Language</span>
                    <select class="form-select form-select-sm" style="width: 130px; font-size: 0.8rem;">
                        <option selected>English</option>
                        <option>Hindi</option>
                        <option>Gujarati</option>
                    </select>
                </div>
            </div>
        </div>
    </div>

    <!-- Bottom Bar: Status banner with last updated timestamp -->
    <div class="p-3 rounded-3 text-white d-flex justify-content-between align-items-center mb-4 shadow-sm" style="background-color: #2563eb;">
        <span class="fw-semibold" style="font-size: 0.9rem;">Profile settings saved securely</span>
        <small class="opacity-75" style="font-size: 0.78rem;">Last updated: Today</small>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function () {
            var editBtn = document.getElementById('editProfileBtn');
            if (!editBtn) return;
            var fields = document.querySelectorAll('.profile-editable');
            var editing = false;

            editBtn.addEventListener('click', function () {
                if (!editing) {
                    fields.forEach(function (field) { field.removeAttribute('readonly'); });
                    if (fields.length) fields[0].focus();
                    editBtn.innerHTML = '<i class="bi bi-save"></i> Save Changes';
                    editing = true;
                } else {
                    fields.forEach(function (field) { field.setAttribute('readonly', 'readonly'); });
                    editBtn.innerHTML = '<i class="bi bi-pencil-square"></i> Edit Profile';
                    editing = false;
                    if (window.bootstrap && window.bootstrap.Modal) {
                    } 
                    alert('Profile updated successfully.');
                }
            });
        });
    </script>
</asp:Content>
