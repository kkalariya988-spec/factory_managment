<%@ Page Title="Quality Inspection" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="QualityInspection.aspx.cs" Inherits="factorymanagment.Machines.QualityInspection" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="mb-0 fw-bold">Quality Inspection</h4>
            <div class="text-muted" style="font-size: 0.85rem;">Record and review pass/fail quality checks</div>
        </div>
        <button type="button" class="btn btn-primary rounded-3 px-3 py-2" data-bs-toggle="modal" data-bs-target="#addInspectionModal">
            <i class="bi bi-plus-lg me-1"></i> Record Inspection
        </button>
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-info mb-3">
        <asp:Label ID="lblAlert" runat="server" />
    </asp:Panel>

    <div class="card border-0 shadow-sm rounded-4">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table align-middle mb-0" style="font-size: 0.9rem;">
                    <thead class="table-light">
                        <tr>
                            <th class="ps-4">Inspection ID</th>
                            <th>Order #</th>
                            <th>Inspector</th>
                            <th>Sample</th>
                            <th>Passed</th>
                            <th>Defects</th>
                            <th>Result</th>
                            <th class="pe-4">Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptInspections" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td class="ps-4 fw-semibold"><%# Eval("InspectionId") %></td>
                                    <td><%# Eval("ProductionOrderNumber") %></td>
                                    <td><%# Eval("InspectorName") == DBNull.Value ? "-" : Eval("InspectorName") %></td>
                                    <td><%# Eval("SampleSize") %></td>
                                    <td><%# Eval("PassedCount") %></td>
                                    <td><%# Eval("DefectCount") %></td>
                                    <td><span class="badge bg-primary-subtle text-primary"><%# Eval("Result") %></span></td>
                                    <td class="pe-4"><%# Convert.ToDateTime(Eval("InspectionDate")).ToString("yyyy-MM-dd") %></td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Add Inspection Modal -->
    <div class="modal fade" id="addInspectionModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content rounded-4 border-0 shadow">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold">Record Quality Inspection</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Inspection ID</label>
                        <asp:TextBox ID="txtInspectionId" runat="server" CssClass="form-control" placeholder="e.g. QC-905" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Production Order</label>
                        <asp:DropDownList ID="ddlOrderNumber" runat="server" CssClass="form-select" />
                    </div>
                    <div class="row g-2 mb-3">
                        <div class="col-md-4">
                            <label class="form-label fw-semibold">Sample Size</label>
                            <asp:TextBox ID="txtSampleSize" runat="server" CssClass="form-control" TextMode="Number" />
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-semibold">Passed</label>
                            <asp:TextBox ID="txtPassedCount" runat="server" CssClass="form-control" TextMode="Number" />
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-semibold">Defects</label>
                            <asp:TextBox ID="txtDefectCount" runat="server" CssClass="form-control" TextMode="Number" />
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Result</label>
                        <asp:DropDownList ID="ddlResult" runat="server" CssClass="form-select">
                            <asp:ListItem Value="Passed" Text="Passed" />
                            <asp:ListItem Value="Rework" Text="Rework" />
                            <asp:ListItem Value="Rejected" Text="Rejected" />
                        </asp:DropDownList>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Remarks</label>
                        <asp:TextBox ID="txtRemarks" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" />
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnAddInspection" runat="server" Text="Save Inspection" CssClass="btn btn-primary" OnClick="btnAddInspection_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
