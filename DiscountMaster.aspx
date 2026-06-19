<%@ Page Title="Discount Master" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DiscountMaster.aspx.cs" Inherits="YourNamespace.DiscountMaster" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid">
        <div class="sales-header">
            <h2><i class="fas fa-percentage"></i> Discount Master</h2>
            <asp:Button ID="btnAddNew" runat="server" CssClass="btn btn-primary" Text="Add New Discount" OnClick="btnAddNew_Click" />
        </div>

        <asp:Panel ID="pnlForm" runat="server" CssClass="form-card" Visible="false">
            <div class="form-section">
                <h4><i class="fas fa-edit"></i> Discount Information</h4>
                
                <div class="form-grid-2">
                    <div class="form-group">
                        <label for="txtDiscountId">Discount ID</label>
                        <asp:TextBox ID="txtDiscountId" runat="server" CssClass="form-control" ReadOnly="true" Placeholder="Auto Generated"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label for="txtDiscountName">Discount Name <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtDiscountName" runat="server" CssClass="form-control" Placeholder="Enter discount name" MaxLength="100" Required="true"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvDiscountName" runat="server" ControlToValidate="txtDiscountName" ErrorMessage="Discount name is required" ForeColor="Red"></asp:RequiredFieldValidator>
                    </div>
                </div>

                <div class="form-grid-2">
                    <div class="form-group">
                        <label for="txtDiscountPercentage">Discount Percentage (%) <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtDiscountPercentage" runat="server" CssClass="form-control" Placeholder="Enter discount percentage (0-100)" TextMode="Number" Required="true" Step="0.01" Min="0" Max="100"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvDiscountPercentage" runat="server" ControlToValidate="txtDiscountPercentage" ErrorMessage="Discount percentage is required" ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:RangeValidator ID="rvDiscountPercentage" runat="server" ControlToValidate="txtDiscountPercentage" MinimumValue="0" MaximumValue="100" Type="Double" ErrorMessage="Discount percentage must be between 0 and 100" ForeColor="Red"></asp:RangeValidator>
                    </div>
                </div>

                <div class="form-actions-inline">
                    <asp:Button ID="btnSave" runat="server" CssClass="btn btn-success" Text="Save" OnClick="btnSave_Click" />
                    <asp:Button ID="btnCancel" runat="server" CssClass="btn btn-secondary" Text="Cancel" OnClick="btnCancel_Click" CausesValidation="false" />
                </div>
            </div>
        </asp:Panel>

        <asp:Panel ID="pnlList" runat="server" CssClass="list-card">
            <div class="list-header">
                <h4><i class="fas fa-list"></i> Discount List</h4>
                <div class="list-actions">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control search-input" Placeholder="Search discount..."></asp:TextBox>
                    <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-info" Text="Search" OnClick="btnSearch_Click" />
                </div>
            </div>

            <div style="overflow-x: auto;">
                <asp:GridView ID="gvDiscountList" runat="server" CssClass="data-table" AutoGenerateColumns="false" OnRowCommand="gvDiscountList_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="DiscountId" HeaderText="ID" ItemStyle-Width="60px" />
                        <asp:BoundField DataField="DiscountName" HeaderText="Name" ItemStyle-Width="250px" />
                        <asp:BoundField DataField="DiscountPercentage" HeaderText="Percentage (%)" ItemStyle-Width="150px" />
                        <asp:TemplateField HeaderText="Actions" ItemStyle-Width="150px">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditRecord" CommandArgument='<%# Eval("DiscountId") %>' CssClass="btn-icon edit" ToolTip="Edit">
                                    <i class="fas fa-edit"></i>
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteRecord" CommandArgument='<%# Eval("DiscountId") %>' CssClass="btn-icon delete" ToolTip="Delete" OnClientClick="return confirm('Are you sure you want to delete this record?');"><i class="fas fa-trash"></i></asp:LinkButton>
                               
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataTemplate>
                        <div class="empty-grid">
                            <i class="fas fa-inbox"></i>
                            <p>No discounts found</p>
                        </div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </div>
        </asp:Panel>

        <asp:Label ID="lblMessage" runat="server" CssClass="status-message"></asp:Label>
    </div>
        <style>
        /* Base Styles */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
  background-color: #f8f9fa;
  color: #333;
  line-height: 1.6;
}

/* Main Container */
.main-container {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

/* Header Styles */
.header {
  background: #6b7f3e;
  color: white;
  padding: 1rem 2rem;
  display: flex;
  justify-content: space-between;
  align-items: center;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  position: sticky;
  top: 0;
  z-index: 1000;
}

.header-left {
  display: flex;
  align-items: center;
  gap: 1rem;
}

.header-logo {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  background: white;
  padding: 5px;
}

.header-right {
  display: flex;
  align-items: center;
  gap: 2rem;
}

.date-selector {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  background: rgba(255, 255, 255, 0.1);
  padding: 0.5rem 1rem;
  border-radius: 20px;
}

.user-info {
  display: flex;
  align-items: center;
  gap: 1rem;
}

.logout-btn {
  background: rgba(255, 255, 255, 0.1);
  color: white;
  padding: 0.5rem 1rem;
  border-radius: 20px;
  text-decoration: none;
  transition: background 0.3s;
}

.logout-btn:hover {
  background: rgba(255, 255, 255, 0.2);
  color: white;
  text-decoration: none;
}

/* Content Wrapper */
.content-wrapper {
  display: flex;
  flex: 1;
}

/* Sidebar Styles */
.sidebar {
  width: 250px;
  background: #6b7f3e;
  color: white;
  padding: 2rem 0;
  box-shadow: 2px 0 10px rgba(0, 0, 0, 0.1);
}

.nav-menu {
  list-style: none;
}

.nav-menu li {
  margin-bottom: 0.5rem;
}

.nav-link {
  display: flex;
  align-items: center;
  gap: 1rem;
  padding: 1rem 2rem;
  color: #bdc3c7;
  text-decoration: none;
  transition: all 0.3s;
}

.nav-link:hover,
.nav-link.active {
  background: #34495e;
  color: #3498db;
  border-right: 3px solid #3498db;
  text-decoration: none;
}

.nav-link i {
  width: 20px;
  text-align: center;
}

/* Main Content */
.main-content {
  flex: 1;
  padding: 2rem;
  overflow-y: auto;
}

/* Page Header */
.page-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 2rem;
  padding-bottom: 1rem;
  border-bottom: 2px solid #e9ecef;
}

.page-header h2 {
  color: #2c3e50;
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

.header-actions {
  display: flex;
  gap: 1rem;
}

/* Document Statistics */
.document-stats,
.approval-stats {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 1.5rem;
  margin-bottom: 2rem;
}

.stat-card {
  background: white;
  padding: 1.5rem;
  border-radius: 10px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  display: flex;
  align-items: center;
  gap: 1rem;
  transition: transform 0.3s, box-shadow 0.3s;
}

.stat-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
}

.stat-icon {
  width: 60px;
  height: 60px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1.5rem;
  color: white;
}

.stat-card.documents .stat-icon {
  background: linear-gradient(135deg, #667eea, #764ba2);
}
.stat-card.pending-docs .stat-icon {
  background: linear-gradient(135deg, #f093fb, #f5576c);
}
.stat-card.completed-docs .stat-icon {
  background: linear-gradient(135deg, #4facfe, #00f2fe);
}
.stat-card.storage .stat-icon {
  background: linear-gradient(135deg, #43e97b, #38f9d7);
}
.stat-card.pending .stat-icon {
  background: linear-gradient(135deg, #ffecd2, #fcb69f);
}
.stat-card.approved .stat-icon {
  background: linear-gradient(135deg, #a8edea, #fed6e3);
}
.stat-card.rejected .stat-icon {
  background: linear-gradient(135deg, #ff9a9e, #fecfef);
}
.stat-card.total .stat-icon {
  background: linear-gradient(135deg, #a18cd1, #fbc2eb);
}

.stat-info h3 {
  font-size: 2rem;
  font-weight: bold;
  color: #2c3e50;
  margin-bottom: 0.5rem;
}

.stat-info p {
  color: #7f8c8d;
  font-size: 0.9rem;
}

/* Form Containers */
.form-container,
.application-form-container,
.multistep-form-container {
  background: white;
  border-radius: 10px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  margin-bottom: 2rem;
}

.form-header {
  padding: 1.5rem 2rem;
  border-bottom: 1px solid #e9ecef;
  display: flex;
  justify-content: space-between;
  align-items: center;
  background: #f8f9fa;
  border-radius: 10px 10px 0 0;
}

.form-header h3 {
  color: #2c3e50;
  margin: 0;
}

.form-progress {
  display: flex;
  align-items: center;
  gap: 1rem;
}

.progress-bar {
  width: 200px;
  height: 8px;
  background: #e9ecef;
  border-radius: 4px;
  overflow: hidden;
}

.progress-fill {
  height: 100%;
  background: linear-gradient(90deg, #667eea, #764ba2);
  transition: width 0.3s ease;
}

.progress-text {
  font-size: 0.9rem;
  color: #6c757d;
}

.form-actions-header {
  display: flex;
  gap: 1rem;
}

/* Application Form Content */
.application-form-content,
.approval-form-content {
  padding: 2rem;
}

.customer-selection-section,
.customer-details-panel,
.comments-section,
.whatsapp-section {
  margin-bottom: 2rem;
  padding: 1.5rem;
  background: #f8f9fa;
  border-radius: 8px;
  border-left: 4px solid #667eea;
}

.customer-selection-section h4,
.customer-details-panel h4,
.comments-section h4,
.whatsapp-section h4 {
  color: #2c3e50;
  margin-bottom: 1rem;
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

/* Document Sections */
.document-sections {
  display: flex;
  flex-direction: column;
  gap: 2rem;
}

.document-section {
  background: white;
  border: 1px solid #e9ecef;
  border-radius: 10px;
  overflow: hidden;
}

.section-header {
  background: #f8f9fa;
  padding: 1rem 1.5rem;
  border-bottom: 1px solid #e9ecef;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.section-header h4 {
  color: #2c3e50;
  margin: 0;
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

.section-status {
  display: flex;
  align-items: center;
  gap: 1rem;
}

.status-indicator {
  padding: 0.25rem 0.75rem;
  border-radius: 15px;
  font-size: 0.8rem;
  font-weight: 500;
}

.status-indicator.empty {
  background: #f8f9fa;
  color: #6c757d;
}

.status-indicator.partial {
  background: #fff3cd;
  color: #856404;
}

.status-indicator.complete {
  background: #d4edda;
  color: #155724;
}

/* Document Grid */
.document-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 1.5rem;
  padding: 1.5rem;
}

.document-upload-item {
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
}

.document-upload-item label {
  font-weight: 500;
  color: #2c3e50;
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

.required {
  color: #e74c3c;
}

.recommended {
  color: #f39c12;
}

/* File Upload Styles */
.file-upload-container {
  position: relative;
}

.file-input {
  display: none;
}

.file-upload-area {
  border: 2px dashed #dee2e6;
  border-radius: 8px;
  padding: 2rem;
  text-align: center;
  cursor: pointer;
  transition: all 0.3s;
  background: #f8f9fa;
}

.file-upload-area:hover,
.file-upload-area.drag-over {
  border-color: #667eea;
  background: #f0f4ff;
}

.file-upload-area i {
  font-size: 2rem;
  color: #6c757d;
  margin-bottom: 0.5rem;
  display: block;
}

.file-upload-area span {
  display: block;
  font-weight: 500;
  color: #495057;
  margin-bottom: 0.25rem;
}

.file-upload-area small {
  color: #6c757d;
  font-size: 0.8rem;
}

/* File Preview */
.file-preview {
  margin-top: 0.5rem;
}

.file-preview-item {
  background: white;
  border: 1px solid #dee2e6;
  border-radius: 6px;
  padding: 0.75rem;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.file-info {
  display: flex;
  align-items: center;
  gap: 0.75rem;
}

.file-info i {
  font-size: 1.5rem;
  color: #667eea;
}

.file-details {
  display: flex;
  flex-direction: column;
}

.file-name {
  font-weight: 500;
  color: #2c3e50;
  font-size: 0.9rem;
}

.file-size {
  color: #6c757d;
  font-size: 0.8rem;
}

.file-actions {
  display: flex;
  gap: 0.5rem;
}

.btn-preview,
.btn-remove {
  background: none;
  border: none;
  padding: 0.25rem;
  border-radius: 4px;
  cursor: pointer;
  transition: background 0.3s;
}

.btn-preview {
  color: #667eea;
}

.btn-preview:hover {
  background: #f0f4ff;
}

.btn-remove {
  color: #e74c3c;
}

.btn-remove:hover {
  background: #fdf2f2;
}

/* Form Grid */
.form-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 1.5rem;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
}

.form-group.full-width {
  grid-column: 1 / -1;
}

.form-group label {
  font-weight: 500;
  color: #2c3e50;
}

.form-control {
  padding: 0.75rem;
  border: 1px solid #ced4da;
  border-radius: 6px;
  font-size: 1rem;
  transition: border-color 0.3s, box-shadow 0.3s;
}

.form-control:focus {
  outline: none;
  border-color: #667eea;
  box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
}

/* Character Counter */
.char-counter {
  text-align: right;
  font-size: 0.8rem;
  color: #6c757d;
  margin-top: 0.25rem;
}

.char-limit {
  font-size: 0.8rem;
  color: #6c757d;
  font-weight: normal;
}

/* Customer Info Grid */
.customer-info-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 1rem;
}

.info-item {
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
}

.info-item.full-width {
  grid-column: 1 / -1;
}

.info-item label {
  font-weight: 500;
  color: #6c757d;
  font-size: 0.9rem;
}

.info-item span {
  color: #2c3e50;
  font-weight: 500;
}

/* WhatsApp Section */
.whatsapp-options {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.whatsapp-checkbox {
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

.whatsapp-message {
  font-family: monospace;
  background: #f8f9fa;
  resize: vertical;
}

.whatsapp-actions {
  display: flex;
  gap: 1rem;
}

.whatsapp-btn,
.whatsapp-btn-small {
  background: #25d366;
  color: white;
  border: none;
  padding: 0.5rem 1rem;
  border-radius: 6px;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  gap: 0.5rem;
  transition: background 0.3s;
}

.whatsapp-btn:hover,
.whatsapp-btn-small:hover {
  background: #128c7e;
  color: white;
  text-decoration: none;
}

.whatsapp-btn-small {
  padding: 0.25rem 0.5rem;
  font-size: 0.8rem;
}

/* Reference Section */
.reference-section {
  margin-bottom: 2rem;
  padding: 1rem;
  background: #f8f9fa;
  border-radius: 6px;
  border-left: 3px solid #667eea;
}

.reference-section h5 {
  color: #2c3e50;
  margin-bottom: 1rem;
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

/* Form Actions */
.form-actions,
.form-navigation {
  display: flex;
  gap: 1rem;
  align-items: center;
  padding: 1.5rem 2rem;
  background: #f8f9fa;
  border-top: 1px solid #e9ecef;
  border-radius: 0 0 10px 10px;
}

/* Buttons */
.btn {
  padding: 0.75rem 1.5rem;
  border: none;
  border-radius: 6px;
  font-size: 1rem;
  font-weight: 500;
  cursor: pointer;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  gap: 0.5rem;
  transition: all 0.3s;
}

.btn-primary {
  background: linear-gradient(135deg, #667eea, #764ba2);
  color: white;
}

.btn-primary:hover {
  background: linear-gradient(135deg, #5a6fd8, #6a4190);
  color: white;
  text-decoration: none;
}

.btn-secondary {
  background: #6c757d;
  color: white;
}

.btn-secondary:hover {
  background: #5a6268;
  color: white;
  text-decoration: none;
}

.btn-success {
  background: #28a745;
  color: white;
}

.btn-success:hover {
  background: #218838;
  color: white;
  text-decoration: none;
}

.btn-info {
  background: #17a2b8;
  color: white;
}

.btn-info:hover {
  background: #138496;
  color: white;
  text-decoration: none;
}

.btn-warning {
  background: #ffc107;
  color: #212529;
}

.btn-warning:hover {
  background: #e0a800;
  color: #212529;
  text-decoration: none;
}

.btn-danger {
  background: #dc3545;
  color: white;
}

.btn-danger:hover {
  background: #c82333;
  color: white;
  text-decoration: none;
}

.btn-sm {
  padding: 0.5rem 1rem;
  font-size: 0.9rem;
}

.btn-close {
  background: none;
  border: none;
  font-size: 1.5rem;
  cursor: pointer;
  color: #6c757d;
  padding: 0.25rem;
}

.btn-close:hover {
  color: #000;
}

/* Search Container */
.search-container {
  background: white;
  padding: 1.5rem;
  border-radius: 10px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  margin-bottom: 2rem;
}

.search-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 1rem;
  align-items: end;
}

.search-group {
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
}

.search-group label {
  font-weight: 500;
  color: #2c3e50;
  font-size: 0.9rem;
}

.search-actions {
  display: flex;
  gap: 0.5rem;
}

/* Table Container */
.table-container {
  background: white;
  border-radius: 10px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  overflow: hidden;
}

.table-header {
  padding: 1.5rem;
  background: #f8f9fa;
  border-bottom: 1px solid #e9ecef;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.table-header h4 {
  color: #2c3e50;
  margin: 0;
}

.table-info {
  display: flex;
  align-items: center;
  gap: 2rem;
}

.record-count {
  color: #6c757d;
  font-size: 0.9rem;
}

.table-actions {
  display: flex;
  gap: 0.5rem;
}

/* Data Table */
.data-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 0.9rem;
}

.data-table th {
  background: #f8f9fa;
  padding: 1rem 0.75rem;
  text-align: left;
  font-weight: 600;
  color: #2c3e50;
  border-bottom: 2px solid #e9ecef;
}

.data-table td {
  padding: 0.75rem;
  border-bottom: 1px solid #e9ecef;
  vertical-align: middle;
}

.data-table tr:hover {
  background: #f8f9fa;
}

/* Document Status Summary */
.document-status-summary {
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
}

.document-status-summary small {
  color: #6c757d;
  font-size: 0.8rem;
}

/* Progress Bar Small */
.progress-bar-small {
  width: 80px;
  height: 6px;
  background: #e9ecef;
  border-radius: 3px;
  overflow: hidden;
  margin-bottom: 0.25rem;
}

.progress-fill-small {
  height: 100%;
  background: linear-gradient(90deg, #667eea, #764ba2);
  transition: width 0.3s ease;
}

/* Status Badges */
.status-badge {
  padding: 0.25rem 0.75rem;
  border-radius: 15px;
  font-size: 0.8rem;
  font-weight: 500;
  text-transform: uppercase;
}

.status-complete {
  background: #d4edda;
  color: #155724;
}

.status-review {
  background: #cce7ff;
  color: #004085;
}

.status-incomplete {
  background: #fff3cd;
  color: #856404;
}

.status-draft {
  background: #f8d7da;
  color: #721c24;
}

.status-unknown {
  background: #e2e3e5;
  color: #383d41;
}

.status-inprogress {
  background: #fff3cd;
  color: #856404;
}

.status-approved {
  background: #d4edda;
  color: #155724;
}

.status-rejected {
  background: #f8d7da;
  color: #721c24;
}

/* Action Buttons */
.action-buttons {
  display: flex;
  gap: 0.25rem;
}

.action-btn {
  padding: 0.5rem;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 32px;
  height: 32px;
  transition: all 0.3s;
}

.view-btn {
  background: #17a2b8;
  color: white;
}

.view-btn:hover {
  background: #138496;
  color: white;
  text-decoration: none;
}

.edit-btn {
  background: #ffc107;
  color: #212529;
}

.edit-btn:hover {
  background: #e0a800;
  color: #212529;
  text-decoration: none;
}

.delete-btn {
  background: #dc3545;
  color: white;
}

.delete-btn:hover {
  background: #c82333;
  color: white;
  text-decoration: none;
}

.download-btn {
  background: #28a745;
  color: white;
}

.download-btn:hover {
  background: #218838;
  color: white;
  text-decoration: none;
}

.validate-btn {
  background: #6f42c1;
  color: white;
}

.validate-btn:hover {
  background: #5a32a3;
  color: white;
  text-decoration: none;
}

.status-btn {
  background: #fd7e14;
  color: white;
}

.status-btn:hover {
  background: #e8650e;
  color: white;
  text-decoration: none;
}

/* Bulk Actions Panel */
.bulk-actions-panel {
  background: white;
  border: 1px solid #dee2e6;
  border-radius: 8px;
  margin-bottom: 1rem;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.bulk-actions-header {
  background: #f8f9fa;
  padding: 1rem 1.5rem;
  border-bottom: 1px solid #dee2e6;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.bulk-actions-header h4 {
  margin: 0;
  color: #2c3e50;
}

.bulk-actions-content {
  padding: 1.5rem;
}

.bulk-action-item {
  display: flex;
  align-items: center;
  gap: 1rem;
  margin-bottom: 1rem;
}

.bulk-action-item:last-child {
  margin-bottom: 0;
}

/* Pager */
.pager {
  padding: 1rem;
  text-align: center;
  background: #f8f9fa;
  border-top: 1px solid #e9ecef;
}

.pager a,
.pager span {
  display: inline-block;
  padding: 0.5rem 0.75rem;
  margin: 0 0.25rem;
  border: 1px solid #dee2e6;
  border-radius: 4px;
  text-decoration: none;
  color: #667eea;
}

.pager a:hover {
  background: #e9ecef;
  text-decoration: none;
}

.pager span {
  background: #667eea;
  color: white;
  border-color: #667eea;
}

/* Empty Data */
.empty-data {
  text-align: center;
  padding: 3rem;
  color: #6c757d;
}

.empty-data i {
  margin-bottom: 1rem;
  opacity: 0.5;
}

.empty-data h4 {
  margin-bottom: 0.5rem;
  color: #495057;
}

/* Modal Styles */
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 2000;
}

.modal-content {
  background: white;
  border-radius: 10px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
  max-width: 90vw;
  max-height: 90vh;
  overflow: hidden;
  display: flex;
  flex-direction: column;
}

.document-modal {
  width: 80vw;
  height: 80vh;
}

.modal-header {
  padding: 1.5rem;
  border-bottom: 1px solid #e9ecef;
  display: flex;
  justify-content: space-between;
  align-items: center;
  background: #f8f9fa;
}

.modal-header h4 {
  margin: 0;
  color: #2c3e50;
}

.modal-body {
  padding: 1.5rem;
  flex: 1;
  overflow: auto;
}

.modal-footer {
  padding: 1rem 1.5rem;
  border-top: 1px solid #e9ecef;
  display: flex;
  justify-content: flex-end;
  gap: 1rem;
  background: #f8f9fa;
}

/* Message Styles */
.message {
  padding: 0.75rem 1rem;
  border-radius: 6px;
  margin: 1rem 0;
  font-weight: 500;
}

.success-message {
  background: #d4edda;
  color: #155724;
  border: 1px solid #c3e6cb;
}

.error-message {
  background: #f8d7da;
  color: #721c24;
  border: 1px solid #f5c6cb;
}

.info-message {
  background: #cce7ff;
  color: #004085;
  border: 1px solid #b3d7ff;
}

/* Form Steps */
.form-steps {
  display: flex;
  justify-content: center;
  margin-bottom: 2rem;
  padding: 1rem;
  background: #f8f9fa;
  border-radius: 10px 10px 0 0;
}

.step {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 0.5rem;
  padding: 1rem;
  border-radius: 8px;
  margin: 0 0.5rem;
  transition: all 0.3s;
  position: relative;
}

.step::after {
  content: "";
  position: absolute;
  right: -1rem;
  top: 50%;
  transform: translateY(-50%);
  width: 2rem;
  height: 2px;
  background: #dee2e6;
}

.step:last-child::after {
  display: none;
}

.step i {
  font-size: 1.5rem;
  color: #6c757d;
}

.step span {
  font-size: 0.9rem;
  color: #6c757d;
  font-weight: 500;
}

.step.active {
  background: #667eea;
  color: white;
}

.step.active i,
.step.active span {
  color: white;
}

.step.completed {
  background: #28a745;
  color: white;
}

.step.completed i,
.step.completed span {
  color: white;
}

.step.completed::after {
  background: #28a745;
}

/* Step Content */
.step-content {
  padding: 2rem;
}

/* ========================================
   SALES INVOICE STYLES
   ======================================== */

.sales-container {
  padding: 0;
}

.sales-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 2rem;
  padding-bottom: 1rem;
  border-bottom: 2px solid #e9ecef;
}

.sales-header h2 {
  color: #2c3e50;
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

/* Invoice Form Card */
.form-card {
  background: white;
  border-radius: 10px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  overflow: hidden;
}

.form-section {
  padding: 1.5rem;
  border-bottom: 1px solid #e9ecef;
}

.form-section h4 {
  color: #2c3e50;
  margin-bottom: 1rem;
  display: flex;
  align-items: center;
  gap: 0.5rem;
  font-size: 1rem;
}

.invoice-header-info,
.customer-section,
.items-selection,
.items-grid-section,
.summary-section,
.payment-section {
  background: #fafafa;
  border-left: 4px solid #667eea;
}

.form-grid-2 {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 1.5rem;
}

.form-grid-3 {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 1.5rem;
}

.form-grid-4 {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 1.5rem;
}

@media (max-width: 768px) {
  .form-grid-3,
  .form-grid-4 {
    grid-template-columns: 1fr;
  }
}

/* Input Group */
.input-group {
  display: flex;
  gap: 0.5rem;
}

.input-group .form-control {
  flex: 1;
}

.btn-icon {
  padding: 0.5rem 0.75rem;
  border: 1px solid #ced4da;
  background: white;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  font-size: 0.9rem;
}

.btn-icon:hover {
  background: #f8f9fa;
  border-color: #667eea;
  color: #667eea;
}

.btn-icon.delete {
  color: #dc3545;
}

.btn-icon.delete:hover {
  background: #fdf2f2;
  border-color: #dc3545;
}

.btn-icon.edit {
  color: #ffc107;
}

.btn-icon.edit:hover {
  background: #fffaf0;
  border-color: #ffc107;
}

.btn-icon.print {
  color: #17a2b8;
}

.btn-icon.print:hover {
  background: #f0f8fa;
  border-color: #17a2b8;
}

.btn-icon.view {
  color: #28a745;
}

.btn-icon.view:hover {
  background: #f0fdf4;
  border-color: #28a745;
}

/* Data Grid */
.data-grid {
  width: 100%;
  border-collapse: collapse;
  margin: 0;
}

.data-grid thead {
  background: #f8f9fa;
}

.data-grid th {
  padding: 1rem 0.75rem;
  text-align: left;
  font-weight: 600;
  color: #2c3e50;
  border-bottom: 2px solid #e9ecef;
  border-right: 1px solid #e9ecef;
}

.data-grid th:last-child {
  border-right: none;
}

.data-grid td {
  padding: 0.75rem;
  border-bottom: 1px solid #e9ecef;
  border-right: 1px solid #e9ecef;
}

.data-grid td:last-child {
  border-right: none;
}

.data-grid tbody tr:hover {
  background: #f9f9f9;
}

/* Empty Grid */
.empty-grid {
  padding: 3rem;
  text-align: center;
  color: #6c757d;
}

.empty-grid i {
  font-size: 2rem;
  margin-bottom: 1rem;
  opacity: 0.5;
  display: block;
}

.empty-grid p {
  margin: 0;
  font-size: 1rem;
}

/* Summary Section */
.summary-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 1rem;
}

.summary-item {
  display: flex;
  justify-content: space-between;
  padding: 0.75rem;
  background: white;
  border: 1px solid #dee2e6;
  border-radius: 6px;
}

.summary-item label {
  font-weight: 600;
  color: #2c3e50;
}

.summary-value {
  font-weight: 600;
  color: #667eea;
}

.summary-item.highlight {
  background: linear-gradient(135deg, #667eea, #764ba2);
  color: white;
  border: none;
}

.summary-item.highlight label,
.summary-item.highlight .summary-value {
  color: white;
}

/* Payment Options */
.payment-options {
  display: flex;
  flex-wrap: wrap;
  gap: 1rem;
}

.payment-checkbox {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  cursor: pointer;
  padding: 0.5rem;
  border-radius: 6px;
  transition: background 0.3s;
}

.payment-checkbox:hover {
  background: #f0f4ff;
}

.payment-checkbox input[type="radio"] {
  cursor: pointer;
}

.payment-label {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  font-weight: 500;
  color: #2c3e50;
}

.payment-label i {
  font-size: 1.1rem;
}

/* Form Actions */
.form-actions-inline {
  display: flex;
  gap: 1rem;
  justify-content: flex-end;
  margin-top: 1rem;
  padding-top: 1rem;
  border-top: 1px solid #e9ecef;
}

.form-actions-footer {
  display: flex;
  gap: 1rem;
  justify-content: flex-end;
  padding: 1.5rem;
  background: #f8f9fa;
  border-top: 1px solid #e9ecef;
}

.btn-lg {
  padding: 0.75rem 2rem;
  font-size: 1rem;
}

/* Status Messages */
.status-message {
  display: block;
  padding: 1rem;
  margin: 1rem 0;
  border-radius: 6px;
  font-weight: 500;
}

.status-message.success {
  background: #d4edda;
  color: #155724;
  border: 1px solid #c3e6cb;
}

.status-message.error {
  background: #f8d7da;
  color: #721c24;
  border: 1px solid #f5c6cb;
}

.status-message.warning {
  background: #fff3cd;
  color: #856404;
  border: 1px solid #ffeaa7;
}

.status-message.info {
  background: #cce7ff;
  color: #004085;
  border: 1px solid #b3d7ff;
}

/* List Card */
.list-card {
  background: white;
  border-radius: 10px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  overflow: hidden;
}

.list-header {
  padding: 1.5rem;
  background: #f8f9fa;
  border-bottom: 1px solid #e9ecef;
}

.list-header h4 {
  color: #2c3e50;
  margin: 0 0 1rem 0;
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

.list-actions {
  display: flex;
  gap: 1rem;
  align-items: flex-end;
}

.search-input {
  flex: 1;
  max-width: 300px;
}

/* Card animations */
@keyframes slideIn {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.form-card {
  animation: slideIn 0.3s ease;
}

@keyframes fadeIn {
  from {
    opacity: 0;
  }
  to {
    opacity: 1;
  }
}

.status-message {
  animation: fadeIn 0.3s ease;
}

/* Hover effects for form sections */
.form-section {
  transition: background 0.3s;
}

.form-section:hover {
  background: #f5f5f5;
}

.step-content h4 {
  color: #2c3e50;
  margin-bottom: 1.5rem;
  display: flex;
  align-items: center;
  gap: 0.5rem;
  padding-bottom: 0.5rem;
  border-bottom: 2px solid #e9ecef;
}

/* Responsive Design */
@media (max-width: 768px) {
  .content-wrapper {
    flex-direction: column;
  }

  .sidebar {
    width: 100%;
    padding: 1rem 0;
  }

  .nav-menu {
    display: flex;
    overflow-x: auto;
    padding: 0 1rem;
  }

  .nav-menu li {
    margin-bottom: 0;
    margin-right: 0.5rem;
    white-space: nowrap;
  }

  .nav-link {
    padding: 0.75rem 1rem;
    border-right: none;
    border-radius: 6px;
  }

  .nav-link:hover,
  .nav-link.active {
    border-right: none;
    border-bottom: 3px solid #3498db;
  }

  .main-content {
    padding: 1rem;
  }

  .page-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 1rem;
  }

  .header-actions {
    width: 100%;
    justify-content: flex-start;
  }

  .document-stats,
  .approval-stats {
    grid-template-columns: 1fr;
  }

  .form-grid,
  .search-grid {
    grid-template-columns: 1fr;
  }

  .document-grid {
    grid-template-columns: 1fr;
  }

  .form-actions,
  .form-navigation {
    flex-direction: column;
    align-items: stretch;
  }

  .table-container {
    overflow-x: auto;
  }

  .data-table {
    min-width: 800px;
  }

  .action-buttons {
    flex-wrap: wrap;
  }

  .modal-content {
    max-width: 95vw;
    max-height: 95vh;
  }

  .document-modal {
    width: 95vw;
    height: 95vh;
  }

  .form-steps {
    flex-wrap: wrap;
    justify-content: flex-start;
  }

  .step {
    margin: 0.25rem;
  }

  .step::after {
    display: none;
  }
}

@media (max-width: 480px) {
  .header {
    padding: 1rem;
    flex-direction: column;
    gap: 1rem;
  }

  .header-right {
    flex-direction: column;
    gap: 1rem;
    width: 100%;
  }

  .date-selector,
  .user-info {
    justify-content: center;
  }

  .stat-card {
    flex-direction: column;
    text-align: center;
  }

  .form-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 1rem;
  }

  .form-progress {
    width: 100%;
  }

  .progress-bar {
    width: 100%;
  }

  .table-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 1rem;
  }

  .table-info {
    flex-direction: column;
    align-items: flex-start;
    gap: 1rem;
    width: 100%;
  }

  .table-actions {
    width: 100%;
    justify-content: flex-start;
  }
}

/* Print Styles */
@media print {
  .sidebar,
  .header,
  .form-actions,
  .form-navigation,
  .action-buttons,
  .search-container,
  .table-actions {
    display: none !important;
  }

  .main-content {
    padding: 0;
  }

  .content-wrapper {
    flex-direction: column;
  }

  .data-table {
    font-size: 0.8rem;
  }

  .data-table th,
  .data-table td {
    padding: 0.5rem 0.25rem;
  }
}

/* Animation Classes */
.fade-in {
  animation: fadeIn 0.3s ease-in;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.slide-in {
  animation: slideIn 0.3s ease-out;
}

@keyframes slideIn {
  from {
    transform: translateX(-100%);
  }
  to {
    transform: translateX(0);
  }
}

/* Utility Classes */
.text-center {
  text-align: center;
}
.text-right {
  text-align: right;
}
.text-left {
  text-align: left;
}
.d-none {
  display: none;
}
.d-block {
  display: block;
}
.d-flex {
  display: flex;
}
.justify-content-between {
  justify-content: space-between;
}
.align-items-center {
  align-items: center;
}
.gap-1 {
  gap: 0.5rem;
}
.gap-2 {
  gap: 1rem;
}
.gap-3 {
  gap: 1.5rem;
}
.mb-0 {
  margin-bottom: 0;
}
.mb-1 {
  margin-bottom: 0.5rem;
}
.mb-2 {
  margin-bottom: 1rem;
}
.mb-3 {
  margin-bottom: 1.5rem;
}
.mt-0 {
  margin-top: 0;
}
.mt-1 {
  margin-top: 0.5rem;
}
.mt-2 {
  margin-top: 1rem;
}
.mt-3 {
  margin-top: 1.5rem;
}
.p-0 {
  padding: 0;
}
.p-1 {
  padding: 0.5rem;
}
.p-2 {
  padding: 1rem;
}
.p-3 {
  padding: 1.5rem;
}
.w-100 {
  width: 100%;
}
.h-100 {
  height: 100%;
}

    </style>
</asp:Content>
