<%@ Page Title="Add CNC Plan" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header with Back Button -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div class="d-flex align-items-center gap-3">
            <a href="~/CNCPlanning" runat="server" class="btn btn-light bg-white border shadow-sm rounded-circle p-2 text-dark d-flex align-items-center justify-content-center" style="width: 40px; height: 40px;">
                <i class="bi bi-chevron-left fs-5"></i>
            </a>
            <div>
                <h4 class="mb-0 fw-bold">Add CNC Plan</h4>
                <div class="text-muted" style="font-size: 0.85rem;">CNC Planning</div>
            </div>
        </div>
        <div class="d-flex align-items-center bg-white px-3 py-2 rounded-pill shadow-sm">
            <div class="bg-primary bg-opacity-10 text-primary rounded-circle d-flex justify-content-center align-items-center me-2" style="width: 30px; height: 30px;">
                <i class="bi bi-person-fill"></i>
            </div>
            <span class="fw-semibold" style="font-size: 0.9rem;">Admin <i class="bi bi-chevron-down ms-1" style="font-size: 0.7rem;"></i></span>
        </div>
    </div>

    <!-- Main Content: Form (Left 8 cols) & Plan Summary / Attachments (Right 4 cols) -->
    <div class="row g-4 mb-4">
        <!-- Left: Form Sections -->
        <div class="col-lg-8">
            <div class="card border-0 shadow-sm rounded-4 p-4">
                <!-- Section 1: Plan Summary -->
                <div class="mb-4">
                    <div class="d-flex align-items-center gap-2 mb-3">
                        <i class="bi bi-card-checklist text-primary fs-5"></i>
                        <h6 class="fw-bold mb-0">Plan Summary</h6>
                    </div>
                    <div class="row g-3">
                        <div class="col-md-4">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">Plan ID</label>
                            <input type="text" class="form-control bg-light" value="PLAN - 2505 - 001" readonly style="font-size: 0.85rem;" />
                            <small class="text-muted" style="font-size: 0.7rem;">(Auto generated)</small>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">Part / Job Name</label>
                            <select class="form-select" style="font-size: 0.85rem;">
                                <option selected disabled>Enter part or job name</option>
                                <option>Gear Housing</option>
                                <option>Shaft Holder</option>
                                <option>Valve Block</option>
                                <option>Motor Bracket</option>
                            </select>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">Customer / Project</label>
                            <select class="form-select" style="font-size: 0.85rem;">
                                <option selected disabled>Select customer or project</option>
                                <option>Apex Industries</option>
                                <option>Bhumi Steel Works</option>
                                <option>Precision Automations</option>
                            </select>
                        </div>

                        <div class="col-md-4">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">Plan Date</label>
                            <div class="input-group">
                                <input type="text" class="form-control" value="12 May 2026" style="font-size: 0.85rem;" />
                                <span class="input-group-text bg-white"><i class="bi bi-calendar-event text-muted"></i></span>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">Priority</label>
                            <select class="form-select" style="font-size: 0.85rem;">
                                <option selected disabled>Select priority</option>
                                <option>High</option>
                                <option>Medium</option>
                                <option>Low</option>
                            </select>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">Plan Type</label>
                            <select class="form-select" style="font-size: 0.85rem;">
                                <option selected disabled>Select plan type</option>
                                <option>Standard Machining</option>
                                <option>High Precision</option>
                                <option>Prototyping</option>
                            </select>
                        </div>

                        <div class="col-12">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">Plan Description</label>
                            <textarea class="form-control" rows="2" placeholder="Enter plan description (Optional)" style="font-size: 0.85rem;"></textarea>
                            <div class="text-end text-muted mt-1" style="font-size: 0.7rem;">0 / 200</div>
                        </div>
                    </div>
                </div>

                <hr class="my-4 text-muted opacity-25" />

                <!-- Section 2: Machine & Material Details -->
                <div class="mb-4">
                    <div class="d-flex align-items-center gap-2 mb-3">
                        <i class="bi bi-cpu text-primary fs-5"></i>
                        <h6 class="fw-bold mb-0">Machine & Material Details</h6>
                    </div>
                    <div class="row g-3">
                        <div class="col-md-4">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">Machine</label>
                            <select class="form-select" style="font-size: 0.85rem;">
                                <option selected disabled>Select machine</option>
                                <option>CNC-01 (3-Axis VMC)</option>
                                <option>CNC-02 (5-Axis Lathe)</option>
                                <option>CNC-03 (Milling Machine)</option>
                            </select>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">Material</label>
                            <select class="form-select" style="font-size: 0.85rem;">
                                <option selected disabled>Select material</option>
                                <option>Aluminum 6061</option>
                                <option>Steel 1045</option>
                                <option>Cast Iron</option>
                                <option>Brass 360</option>
                            </select>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">Material Grade / Specification</label>
                            <select class="form-select" style="font-size: 0.85rem;">
                                <option selected disabled>Enter grade or specification</option>
                                <option>T6 Heat Treated</option>
                                <option>Annealed Grade 2</option>
                                <option>Cold Drawn ASTM A108</option>
                            </select>
                        </div>

                        <div class="col-md-4">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">Quantity</label>
                            <div class="input-group">
                                <input type="number" class="form-control" placeholder="Enter quantity" style="font-size: 0.85rem;" />
                                <span class="input-group-text bg-light text-muted" style="font-size: 0.8rem;">Pcs</span>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">Unit</label>
                            <select class="form-select" style="font-size: 0.85rem;">
                                <option selected disabled>Select unit</option>
                                <option>Pcs</option>
                                <option>Kg</option>
                                <option>Batches</option>
                            </select>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">Estimated Time (Hrs)</label>
                            <div class="input-group">
                                <input type="number" step="0.5" class="form-control" placeholder="Enter estimated time" style="font-size: 0.85rem;" />
                                <span class="input-group-text bg-light text-muted" style="font-size: 0.8rem;">Hrs</span>
                            </div>
                        </div>
                    </div>
                </div>

                <hr class="my-4 text-muted opacity-25" />

                <!-- Section 3: Schedule Details -->
                <div class="mb-4">
                    <div class="d-flex align-items-center gap-2 mb-3">
                        <i class="bi bi-calendar-check text-primary fs-5"></i>
                        <h6 class="fw-bold mb-0">Schedule Details</h6>
                    </div>
                    <div class="row g-3">
                        <div class="col-md-4">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">Start Date & Time</label>
                            <div class="input-group">
                                <input type="text" class="form-control" value="13 May 2026 , 09 : 00 AM" style="font-size: 0.85rem;" />
                                <span class="input-group-text bg-white"><i class="bi bi-calendar-event text-muted"></i></span>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">End Date & Time</label>
                            <div class="input-group">
                                <input type="text" class="form-control" value="13 May 2026 , 05 : 00 PM" style="font-size: 0.85rem;" />
                                <span class="input-group-text bg-white"><i class="bi bi-calendar-event text-muted"></i></span>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">Shift</label>
                            <select class="form-select" style="font-size: 0.85rem;">
                                <option selected disabled>Select shift</option>
                                <option>Shift A (08:00 AM - 04:00 PM)</option>
                                <option>Shift B (04:00 PM - 12:00 AM)</option>
                                <option>Night Shift (12:00 AM - 08:00 AM)</option>
                            </select>
                        </div>

                        <div class="col-md-4">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">Planner / Assigned To</label>
                            <select class="form-select" style="font-size: 0.85rem;">
                                <option selected disabled>Select planner or user</option>
                                <option>Khushi Patel (Production Mgr)</option>
                                <option>Rahul Verma (CNC Operator)</option>
                            </select>
                        </div>
                        <div class="col-md-8">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">Remarks (Optional)</label>
                            <input type="text" class="form-control" placeholder="Enter any remarks" style="font-size: 0.85rem;" />
                            <div class="text-end text-muted mt-1" style="font-size: 0.7rem;">0 / 200</div>
                        </div>
                    </div>
                </div>

                <!-- Cancel Button on Left Side footer -->
                <div>
                    <a href="~/CNCPlanning" runat="server" class="btn btn-white bg-white border px-4 py-2 rounded-3 text-secondary shadow-sm">Cancel</a>
                </div>
            </div>
        </div>

        <!-- Right: Summary Card & Attachments -->
        <div class="col-lg-4 d-flex flex-column gap-3">
            <!-- Plan Summary Card -->
            <div class="card border-0 shadow-sm rounded-4 p-3">
                <div class="d-flex align-items-center gap-2 mb-3">
                    <i class="bi bi-card-text text-primary"></i>
                    <h6 class="fw-bold mb-0" style="font-size: 0.9rem;">Plan Summary</h6>
                </div>
                <div class="d-flex flex-column gap-3">
                    <div class="d-flex align-items-center gap-2">
                        <div class="rounded-circle d-flex justify-content-center align-items-center" style="width: 32px; height: 32px; background-color: #f3e8ff; color: #9333ea; font-size: 0.9rem;">
                            <i class="bi bi-file-earmark-code"></i>
                        </div>
                        <div>
                            <div class="text-muted" style="font-size: 0.75rem;">Part / Job Name</div>
                            <div class="fw-semibold text-dark" style="font-size: 0.82rem;">-</div>
                        </div>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <div class="rounded-circle d-flex justify-content-center align-items-center" style="width: 32px; height: 32px; background-color: #dbeafe; color: #2563eb; font-size: 0.9rem;">
                            <i class="bi bi-cpu"></i>
                        </div>
                        <div>
                            <div class="text-muted" style="font-size: 0.75rem;">Machine</div>
                            <div class="fw-semibold text-dark" style="font-size: 0.82rem;">-</div>
                        </div>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <div class="rounded-circle d-flex justify-content-center align-items-center" style="width: 32px; height: 32px; background-color: #dcfce7; color: #16a34a; font-size: 0.9rem;">
                            <i class="bi bi-box-seam"></i>
                        </div>
                        <div>
                            <div class="text-muted" style="font-size: 0.75rem;">Material</div>
                            <div class="fw-semibold text-dark" style="font-size: 0.82rem;">-</div>
                        </div>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <div class="rounded-circle d-flex justify-content-center align-items-center" style="width: 32px; height: 32px; background-color: #fef3c7; color: #d97706; font-size: 0.9rem;">
                            <i class="bi bi-hash"></i>
                        </div>
                        <div>
                            <div class="text-muted" style="font-size: 0.75rem;">Quantity</div>
                            <div class="fw-semibold text-dark" style="font-size: 0.82rem;">-</div>
                        </div>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <div class="rounded-circle d-flex justify-content-center align-items-center" style="width: 32px; height: 32px; background-color: #ede9fe; color: #7c3aed; font-size: 0.9rem;">
                            <i class="bi bi-calendar-event"></i>
                        </div>
                        <div>
                            <div class="text-muted" style="font-size: 0.75rem;">Start Date & Time</div>
                            <div class="fw-semibold text-dark" style="font-size: 0.82rem;">-</div>
                        </div>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <div class="rounded-circle d-flex justify-content-center align-items-center" style="width: 32px; height: 32px; background-color: #fee2e2; color: #dc2626; font-size: 0.9rem;">
                            <i class="bi bi-calendar-check"></i>
                        </div>
                        <div>
                            <div class="text-muted" style="font-size: 0.75rem;">End Date & Time</div>
                            <div class="fw-semibold text-dark" style="font-size: 0.82rem;">-</div>
                        </div>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <div class="rounded-circle d-flex justify-content-center align-items-center" style="width: 32px; height: 32px; background-color: #cffafe; color: #0891b2; font-size: 0.9rem;">
                            <i class="bi bi-hourglass-split"></i>
                        </div>
                        <div>
                            <div class="text-muted" style="font-size: 0.75rem;">Estimated Time</div>
                            <div class="fw-semibold text-dark" style="font-size: 0.82rem;">-</div>
                        </div>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <div class="rounded-circle d-flex justify-content-center align-items-center" style="width: 32px; height: 32px; background-color: #ffedd5; color: #ea580c; font-size: 0.9rem;">
                            <i class="bi bi-person"></i>
                        </div>
                        <div>
                            <div class="text-muted" style="font-size: 0.75rem;">Planner</div>
                            <div class="fw-semibold text-dark" style="font-size: 0.82rem;">-</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Attachments Card -->
            <div class="card border-0 shadow-sm rounded-4 p-3">
                <div class="d-flex align-items-center gap-2 mb-2">
                    <i class="bi bi-paperclip text-primary"></i>
                    <h6 class="fw-bold mb-0" style="font-size: 0.9rem;">Attachments</h6>
                </div>
                <div class="border border-2 border-dashed rounded-3 p-3 text-center" style="background-color: #f8fafc; border-color: #cbd5e1 !important;">
                    <div class="rounded-circle bg-primary bg-opacity-10 text-primary d-inline-flex justify-content-center align-items-center mb-2" style="width: 44px; height: 44px; font-size: 1.3rem;">
                        <i class="bi bi-cloud-arrow-up"></i>
                    </div>
                    <div class="text-muted" style="font-size: 0.78rem;">Drag & drop files here<br />or</div>
                    <button type="button" class="btn btn-outline-primary btn-sm rounded-2 my-2 px-3 fw-medium" style="font-size: 0.8rem;">Browse Files</button>
                    <div class="text-muted" style="font-size: 0.68rem;">Supported formats : PDF, DOC, XLS, JPG, PNG<br />Max file size : 10MB</div>
                </div>
            </div>

            <!-- Action Buttons -->
            <div class="d-flex gap-2">
                <button type="button" class="btn btn-white bg-white border flex-grow-1 py-2 rounded-3 fw-semibold text-primary shadow-sm" style="font-size: 0.9rem;">Save as Draft</button>
                <button type="button" class="btn btn-primary flex-grow-1 py-2 rounded-3 fw-semibold shadow-sm" style="background-color: #4379ee; border-color: #4379ee; font-size: 0.9rem;">Create Plan</button>
            </div>
        </div>
    </div>
</asp:Content>
