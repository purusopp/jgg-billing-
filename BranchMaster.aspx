<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BranchMaster.aspx.cs" Inherits="LoanManagementSystem.BranchMaster" MasterPageFile="~/Site.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        * {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
  background-color: #f5f5f5;
  line-height: 1.6;
}

.sidebar {
  width: 250px;
  background-color: #2c3e50;
  color: white;
  padding: 20px 0;
  position: fixed;
  height: 100vh;
  overflow-y: auto;
  z-index: 1000;
}

.main-content {
  margin-left: 250px;
  flex: 1;
  padding: 0;
  min-height: 100vh;
}

.header {
  background-color: white;
  padding: 20px 30px;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 15px;
}

.content {
  padding: 20px;
}

.page-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 25px;
  flex-wrap: wrap;
  gap: 15px;
}

.form-panel {
  background: white;
  border-radius: 8px;
  padding: 25px;
  margin-bottom: 25px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.form-row {
  display: flex;
  gap: 15px;
  margin-bottom: 20px;
  flex-wrap: wrap;
}

.form-group {
  flex: 1;
  min-width: 250px;
  position: relative;
}

.form-group-small {
  flex: 0 0 150px;
  min-width: 150px;
}

.form-group-medium {
  flex: 0 0 200px;
  min-width: 200px;
}

.form-group-large {
  flex: 0 0 300px;
  min-width: 300px;
}

.form-group-full {
  flex: 1 1 100%;
  min-width: 100%;
}

label {
  display: block;
  margin-bottom: 8px;
  font-weight: 500;
  color: #2c3e50;
}

.form-control {
  width: 100%;
  padding: 12px;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 14px;
  transition: border-color 0.3s, box-shadow 0.3s;
}

.form-control:focus {
  outline: none;
  border-color: #3498db;
  box-shadow: 0 0 0 2px rgba(52, 152, 219, 0.2);
}

.required::after {
  content: " *";
  color: #e74c3c;
  font-weight: 700;
}

.form-actions {
  display: flex;
  gap: 10px;
  margin-top: 25px;
  flex-wrap: wrap;
}

/* Card-based form design */
.form-card-container {
  background: white;
  border-radius: 12px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  margin-bottom: 30px;
  animation: slideInUp 0.5s ease-out;
  border: 1px solid #f0f0f0;
}

.card-form {
  padding: 0;
  overflow: hidden;
}

.form-card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 25px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
}

.form-title-section {
  display: flex;
  align-items: center;
  gap: 15px;
}

.form-icon {
  font-size: 28px;
  opacity: 0.9;
}

.form-card-header h4 {
  margin: 0;
  font-size: 20px;
  font-weight: 600;
  letter-spacing: 0.3px;
}

.card-divider {
  height: 2px;
  background: linear-gradient(90deg, transparent, rgba(102, 126, 234, 0.3), transparent);
}

.form-content {
  padding: 25px;
}

.input-icon {
  padding-left: 40px;
  position: relative;
}

.form-group label i {
  margin-right: 8px;
  color: #667eea;
}

.password-input {
  position: relative;
  display: flex;
  align-items: center;
}

.password-input .form-control {
  flex: 1;
  padding-right: 45px;
}

.password-toggle {
  position: absolute;
  right: 12px;
  background: none;
  border: none;
  cursor: pointer;
  color: #7f8c8d;
  font-size: 16px;
  padding: 8px;
  transition: color 0.3s;
}

.password-toggle:hover {
  color: #667eea;
}

.btn {
  padding: 12px 20px;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 14px;
  text-decoration: none;
  display: inline-block;
  margin-right: 10px;
  margin-bottom: 10px;
  transition: all 0.3s;
  text-align: center;
  min-width: 100px;
}

.btn-sm {
  padding: 8px 16px;
  font-size: 12px;
  min-width: 80px;
}

.btn-md {
  padding: 10px 18px;
  font-size: 14px;
  min-width: 100px;
}

.btn-lg {
  padding: 14px 24px;
  font-size: 16px;
  min-width: 120px;
}

.btn-primary {
  background-color: #3498db;
  color: white;
}

.btn-primary:hover {
  background-color: #2980b9;
  transform: translateY(-1px);
}

.btn-success {
  background-color: #27ae60;
  color: white;
}

.btn-success:hover {
  background-color: #229954;
  transform: translateY(-1px);
}

.btn-danger {
  background-color: #e74c3c;
  color: white;
}

.btn-danger:hover {
  background-color: #c0392b;
  transform: translateY(-1px);
}

.btn-secondary {
  background-color: #95a5a6;
  color: white;
}

.btn-secondary:hover {
  background-color: #7f8c8d;
  transform: translateY(-1px);
}

.data-section {
  background: white;
  border-radius: 8px;
  padding: 25px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.data-header {
  margin-bottom: 25px;
}

.data-stats {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 20px;
  margin-bottom: 25px;
}

.stat-card {
  background: white;
  border-radius: 12px;
  padding: 20px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
  display: flex;
  align-items: center;
  gap: 15px;
  border: 1px solid #f0f0f0;
  border-left: 4px solid #667eea;
  transition: all 0.3s;
}

.stat-card:hover {
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
  transform: translateY(-2px);
}

.stat-icon {
  font-size: 32px;
  color: #667eea;
  width: 50px;
  height: 50px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(102, 126, 234, 0.1);
  border-radius: 10px;
}

.stat-content {
  display: flex;
  flex-direction: column;
}

.stat-number {
  font-size: 24px;
  font-weight: 700;
  color: #2c3e50;
}

.stat-label {
  font-size: 12px;
  color: #7f8c8d;
  margin-top: 4px;
}

.data-table {
  width: 100%;
  border-collapse: collapse;
  background-color: white;
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  margin-top: 20px;
}

.data-table th,
.data-table td {
  padding: 12px;
  text-align: left;
  border-bottom: 1px solid #eee;
  font-size: 14px;
}

.data-table th {
  background-color: #f8f9fa;
  font-weight: 600;
  color: #2c3e50;
  position: sticky;
  top: 0;
  z-index: 10;
}

.data-table tr:hover {
  background-color: #f8f9fa;
}

.enhanced-table {
  width: 100%;
  border-collapse: collapse;
  margin-top: 0;
  box-shadow: none;
  border: 1px solid #eee;
}

.enhanced-table thead {
  background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
}

.enhanced-table tbody tr:hover {
  background-color: #f8f9fa;
}

.table-responsive {
  overflow-x: auto;
  -webkit-overflow-scrolling: touch;
}

.alert {
  padding: 15px;
  margin-bottom: 20px;
  border-radius: 4px;
  border: 1px solid transparent;
}

.alert-success {
  background-color: #d4edda;
  border-color: #c3e6cb;
  color: #155724;
}

.alert-danger {
  background-color: #f8d7da;
  border-color: #f5c6cb;
  color: #721c24;
}

.user-details {
  display: flex;
  flex-direction: column;
  gap: 6px;
  padding: 10px;
  background: rgba(102, 126, 234, 0.03);
  border-radius: 8px;
}

.user-name {
  font-weight: 600;
  color: #2c3e50;
  display: flex;
  align-items: center;
  gap: 8px;
}

.user-name i {
  color: #667eea;
}

.user-username {
  font-size: 12px;
  color: #7f8c8d;
  font-style: italic;
}

.user-branch {
  font-size: 12px;
  color: #667eea;
  font-weight: 500;
  display: flex;
  align-items: center;
  gap: 6px;
}

.id-badge {
  background: #ecf0f1;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 600;
  color: #2c3e50;
}

.user-type-badge {
  padding: 6px 12px;
  border-radius: 20px;
  font-size: 12px;
  font-weight: 600;
  text-transform: uppercase;
}

.user-type-admin {
  background-color: #fff5e6;
  color: #f39c12;
}

.user-type-manager {
  background-color: #e3f2fd;
  color: #2196f3;
}

.user-type-user {
  background-color: #e8f5e9;
  color: #4caf50;
}

.status-badge {
  padding: 6px 12px;
  border-radius: 20px;
  font-size: 12px;
  font-weight: 600;
  display: inline-flex;
  align-items: center;
  gap: 6px;
}

.status-active {
  background-color: #d4edda;
  color: #155724;
}

.status-inactive {
  background-color: #f8d7da;
  color: #721c24;
}

.action-buttons {
  display: flex;
  gap: 10px;
  justify-content: center;
  flex-wrap: wrap;
}

.btn-action {
  padding: 8px 12px;
  border-radius: 6px;
  cursor: pointer;
  text-decoration: none;
  border: none;
  font-size: 13px;
  transition: all 0.3s;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  font-weight: 500;
}

.btn-edit {
  background-color: #f39c12;
  color: white;
}

.btn-edit:hover {
  background-color: #e67e22;
  transform: translateY(-2px);
  box-shadow: 0 4px 8px rgba(243, 156, 18, 0.3);
}

.btn-delete {
  background-color: #e74c3c;
  color: white;
}

.btn-delete:hover {
  background-color: #c0392b;
  transform: translateY(-2px);
  box-shadow: 0 4px 8px rgba(231, 76, 60, 0.3);
}

.btn-activate,
.btn-deactivate {
  background-color: #27ae60;
  color: white;
}

.btn-activate:hover,
.btn-deactivate:hover {
  background-color: #229954;
  transform: translateY(-2px);
  box-shadow: 0 4px 8px rgba(39, 174, 96, 0.3);
}

.filter-section.card-filter {
  background: white;
  border-radius: 12px;
  padding: 20px 25px;
  margin-bottom: 25px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
  display: flex;
  gap: 25px;
  flex-wrap: wrap;
  align-items: flex-end;
  border: 1px solid #f0f0f0;
}

.filter-group {
  display: flex;
  flex-direction: column;
  gap: 8px;
  flex: 1;
  min-width: 250px;
}

.filter-group label {
  font-weight: 600;
  color: #2c3e50;
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
}

.filter-group label i {
  color: #667eea;
  font-size: 16px;
}

.filter-control {
  padding: 10px 15px;
  border: 2px solid #e8e8e8;
  border-radius: 8px;
  background: white;
  transition: all 0.3s;
}

.filter-control:focus {
  border-color: #667eea;
  box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
}

.gradient-header {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border-radius: 12px;
  padding: 30px;
  margin-bottom: 30px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  box-shadow: 0 4px 15px rgba(102, 126, 234, 0.2);
}

.header-icon {
  font-size: 40px;
  margin-right: 15px;
  opacity: 0.9;
}

.header-content h3 {
  margin: 0;
  font-size: 24px;
  font-weight: 700;
}

.header-content .page-description {
  margin: 5px 0 0 0;
  opacity: 0.9;
  font-size: 14px;
}

.header-left {
  display: flex;
  align-items: center;
  gap: 15px;
}

.header-right {
  display: flex;
  gap: 10px;
}

.close-btn {
  background: none;
  border: none;
  font-size: 24px;
  cursor: pointer;
  color: #7f8c8d;
  transition: color 0.3s;
  padding: 0;
  min-width: auto;
}

.close-btn:hover {
  color: #e74c3c;
}

/* Enhanced branch master card styling and animations */
.branch-name-cell {
  font-weight: 600;
  color: #2c3e50;
}

.empty-message {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 15px;
  padding: 60px 20px;
  background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
  border-radius: 12px;
  color: #7f8c8d;
}

.empty-message p {
  font-size: 18px;
  margin: 0;
  font-weight: 500;
}

.text-center {
  text-align: center;
}

/* Animations */
@keyframes slideInUp {
  from {
    opacity: 0;
    transform: translateY(30px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

@keyframes fadeInUp {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

@keyframes fadeIn {
  from {
    opacity: 0;
  }
  to {
    opacity: 1;
  }
}

.fade-in-up {
  animation: fadeInUp 0.6s ease-out forwards;
}

.fade-in {
  animation: fadeIn 0.5s ease-out forwards;
}

/* Responsive Design */
@media (max-width: 768px) {
  .sidebar {
    width: 280px;
    transform: translateX(-100%);
  }

  .main-content {
    margin-left: 0;
    padding-top: 60px;
  }

  .form-row {
    flex-direction: column;
    gap: 10px;
  }

  .form-group,
  .form-group-small,
  .form-group-medium,
  .form-group-large {
    min-width: auto;
    flex: 1 1 100%;
  }

  .btn {
    width: 100%;
    margin-bottom: 10px;
    margin-right: 0;
  }

  .form-card-header {
    flex-direction: column;
    text-align: center;
    padding: 20px;
  }

  .data-stats {
    grid-template-columns: 1fr;
    gap: 15px;
  }

  .stat-card {
    justify-content: center;
  }

  .filter-section.card-filter {
    padding: 15px;
    gap: 15px;
  }

  .data-table th,
  .data-table td {
    padding: 10px 8px;
    font-size: 12px;
  }
}

@media (max-width: 480px) {
  .form-card-header {
    padding: 15px;
  }

  .form-icon {
    font-size: 24px;
  }

  .form-card-header h4 {
    font-size: 18px;
  }

  .stat-card {
    padding: 15px;
    flex-direction: column;
    text-align: center;
  }

  .stat-icon {
    width: 40px;
    height: 40px;
    font-size: 24px;
  }

  .stat-number {
    font-size: 20px;
  }

  .data-table th,
  .data-table td {
    padding: 8px 4px;
    font-size: 11px;
  }

  .btn-action {
    padding: 6px 10px;
    font-size: 12px;
  }
}

/* Mobile responsive adjustments for branch master */
@media (max-width: 1024px) {
  .action-buttons {
    gap: 8px;
  }

  .btn-action {
    padding: 7px 10px;
    font-size: 12px;
  }
}

@media (max-width: 768px) {
  .gradient-header {
    flex-direction: column;
    text-align: center;
    padding: 20px;
  }

  .header-left {
    width: 100%;
    justify-content: center;
  }

  .header-right {
    width: 100%;
    justify-content: center;
  }

  .filter-section.card-filter {
    flex-direction: column;
  }

  .filter-group {
    width: 100%;
  }

  .form-card-header {
    padding: 20px;
  }

  .form-content {
    padding: 20px;
  }

  .action-buttons {
    flex-direction: column;
    gap: 6px;
  }

  .btn-action {
    width: 100%;
    justify-content: center;
    padding: 10px 12px;
    font-size: 13px;
  }

  .data-table th,
  .data-table td {
    padding: 10px 6px;
    font-size: 12px;
  }

  .data-stats {
    grid-template-columns: 1fr;
  }
}

@media (max-width: 480px) {
  .gradient-header {
    padding: 15px;
  }

  .header-icon {
    font-size: 32px;
  }

  .header-content h3 {
    font-size: 20px;
  }

  .form-card-header {
    padding: 15px;
  }

  .form-icon {
    font-size: 24px;
  }

  .form-card-header h4 {
    font-size: 18px;
  }

  .form-row {
    flex-direction: column;
  }

  .form-group {
    width: 100%;
  }

  .btn {
    width: 100%;
  }

  .btn-action {
    padding: 8px 10px;
    font-size: 12px;
  }

  .data-table th,
  .data-table td {
    padding: 8px 4px;
    font-size: 11px;
  }

  .filter-section.card-filter {
    padding: 12px;
    gap: 10px;
  }
}

/* Additional animations for branch master */
@keyframes slideInDown {
  from {
    opacity: 0;
    transform: translateY(-20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.gradient-header {
  animation: slideInDown 0.5s ease-out;
}

.form-card-container {
  animation: slideInUp 0.5s ease-out;
}

.enhanced-table tbody tr {
  animation: fadeIn 0.3s ease-in;
  transition: all 0.3s;
}

.enhanced-table tbody tr:hover {
  background-color: #f0f4ff;
  box-shadow: 0 2px 8px rgba(102, 126, 234, 0.1);
}

::-webkit-scrollbar {
  width: 8px;
}

::-webkit-scrollbar-track {
  background: #f1f1f1;
}

::-webkit-scrollbar-thumb {
  background: #c1c1c1;
  border-radius: 4px;
}

::-webkit-scrollbar-thumb:hover {
  background: #a8a8a8;
}

    </style>
    <div class="page-container">
        <!-- Added gradient header with icon and improved styling -->
        <div class="gradient-header">
            <div class="header-left">
                <span class="header-icon">🏢</span>
                <div class="header-content">
                    <h3>Branch Management</h3>
                    <p class="page-description">Manage and organize all branch offices</p>
                </div>
            </div>
            <div class="header-right">
                <asp:Button ID="btnAddNew" runat="server" Text="➕ Add New Branch" CssClass="btn btn-primary btn-lg" OnClick="btnAddNew_Click" />
            </div>
        </div>

        <!-- Enhanced add/edit form with card design -->
        <asp:Panel ID="pnlForm" runat="server" CssClass="form-card-container" Visible="false">
            <div class="form-card-header">
                <div class="form-title-section">
                    <span class="form-icon">🏢</span>
                    <h4 id="formTitle" runat="server">Add New Branch</h4>
                </div>
                <asp:LinkButton ID="lnkClose" runat="server" CssClass="close-btn" OnClick="lnkClose_Click">✕</asp:LinkButton>
            </div>
            <div class="card-divider"></div>
            <div class="form-content">
                <div class="form-row">
                    <div class="form-group">
                        <label for="txtBranchName">
                            <span>🏷️</span> Branch Name
                            <span class="required">*</span>
                        </label>
                        <asp:TextBox ID="txtBranchName" runat="server" CssClass="form-control" placeholder="Enter branch name"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvBranchName" runat="server" ControlToValidate="txtBranchName" ErrorMessage="Branch Name is required" CssClass="error-text" Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <label for="txtCity">
                            <span>🏙️</span> City
                            <span class="required">*</span>
                        </label>
                        <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" placeholder="Enter city"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="txtCity" ErrorMessage="City is required" CssClass="error-text" Display="Dynamic" />
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="ddlState">
                            <span>📍</span> State
                            <span class="required">*</span>
                        </label>
                        <asp:DropDownList ID="ddlState" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">-- Select State --</asp:ListItem>
                            <asp:ListItem Value="Andhra Pradesh">Andhra Pradesh</asp:ListItem>
                            <asp:ListItem Value="Arunachal Pradesh">Arunachal Pradesh</asp:ListItem>
                            <asp:ListItem Value="Assam">Assam</asp:ListItem>
                            <asp:ListItem Value="Bihar">Bihar</asp:ListItem>
                            <asp:ListItem Value="Chhattisgarh">Chhattisgarh</asp:ListItem>
                            <asp:ListItem Value="Goa">Goa</asp:ListItem>
                            <asp:ListItem Value="Gujarat">Gujarat</asp:ListItem>
                            <asp:ListItem Value="Haryana">Haryana</asp:ListItem>
                            <asp:ListItem Value="Himachal Pradesh">Himachal Pradesh</asp:ListItem>
                            <asp:ListItem Value="Jharkhand">Jharkhand</asp:ListItem>
                            <asp:ListItem Value="Karnataka">Karnataka</asp:ListItem>
                            <asp:ListItem Value="Kerala">Kerala</asp:ListItem>
                            <asp:ListItem Value="Madhya Pradesh">Madhya Pradesh</asp:ListItem>
                            <asp:ListItem Value="Maharashtra">Maharashtra</asp:ListItem>
                            <asp:ListItem Value="Manipur">Manipur</asp:ListItem>
                            <asp:ListItem Value="Meghalaya">Meghalaya</asp:ListItem>
                            <asp:ListItem Value="Mizoram">Mizoram</asp:ListItem>
                            <asp:ListItem Value="Nagaland">Nagaland</asp:ListItem>
                            <asp:ListItem Value="Odisha">Odisha</asp:ListItem>
                            <asp:ListItem Value="Punjab">Punjab</asp:ListItem>
                            <asp:ListItem Value="Rajasthan">Rajasthan</asp:ListItem>
                            <asp:ListItem Value="Sikkim">Sikkim</asp:ListItem>
                            <asp:ListItem Value="Tamil Nadu">Tamil Nadu</asp:ListItem>
                            <asp:ListItem Value="Telangana">Telangana</asp:ListItem>
                            <asp:ListItem Value="Tripura">Tripura</asp:ListItem>
                            <asp:ListItem Value="Uttar Pradesh">Uttar Pradesh</asp:ListItem>
                            <asp:ListItem Value="Uttarakhand">Uttarakhand</asp:ListItem>
                            <asp:ListItem Value="West Bengal">West Bengal</asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvState" runat="server" ControlToValidate="ddlState" ErrorMessage="State is required" CssClass="error-text" Display="Dynamic" InitialValue="" />
                    </div>

                    <div class="form-group">
                        <label for="txtPhoneNumber">
                            <span>📱</span> Phone Number
                            <span class="required">*</span>
                        </label>
                        <asp:TextBox ID="txtPhoneNumber" runat="server" CssClass="form-control" placeholder="Enter phone number" MaxLength="10"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPhoneNumber" runat="server" ControlToValidate="txtPhoneNumber" ErrorMessage="Phone Number is required" CssClass="error-text" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revPhoneNumber" runat="server" ControlToValidate="txtPhoneNumber" ValidationExpression="^[0-9]{10}$" ErrorMessage="Phone Number must be 10 digits" CssClass="error-text" Display="Dynamic" />
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="txtLandline">
                            <span>☎️</span> Landline
                        </label>
                        <asp:TextBox ID="txtLandline" runat="server" CssClass="form-control" placeholder="Enter landline number"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label for="txtContactPerson">
                            <span>👤</span> Contact Person
                            <span class="required">*</span>
                        </label>
                        <asp:TextBox ID="txtContactPerson" runat="server" CssClass="form-control" placeholder="Enter contact person name"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvContactPerson" runat="server" ControlToValidate="txtContactPerson" ErrorMessage="Contact Person is required" CssClass="error-text" Display="Dynamic" />
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="txtMobileNo">
                            <span>📲</span> Mobile No.
                            <span class="required">*</span>
                        </label>
                        <asp:TextBox ID="txtMobileNo" runat="server" CssClass="form-control" placeholder="Enter mobile number" MaxLength="10"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvMobileNo" runat="server" ControlToValidate="txtMobileNo" ErrorMessage="Mobile No. is required" CssClass="error-text" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revMobileNo" runat="server" ControlToValidate="txtMobileNo" ValidationExpression="^[0-9]{10}$" ErrorMessage="Mobile No. must be 10 digits" CssClass="error-text" Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <label for="txtEmailId">
                            <span>✉️</span> Email ID
                            <span class="required">*</span>
                        </label>
                        <asp:TextBox ID="txtEmailId" runat="server" CssClass="form-control" placeholder="Enter email address" TextMode="Email"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmailId" runat="server" ControlToValidate="txtEmailId" ErrorMessage="Email ID is required" CssClass="error-text" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revEmailId" runat="server" ControlToValidate="txtEmailId" ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$" ErrorMessage="Invalid email format" CssClass="error-text" Display="Dynamic" />
                    </div>
                </div>

                <div class="form-actions">
                    <asp:Button ID="btnSave" runat="server" Text="💾 Save" CssClass="btn btn-success btn-lg" OnClick="btnSave_Click" />
                    <asp:Button ID="btnCancel" runat="server" Text="✕ Cancel" CssClass="btn btn-secondary btn-lg" OnClick="btnCancel_Click" CausesValidation="false" />
                </div>

                <asp:Label ID="lblMessage" runat="server" CssClass="message-label"></asp:Label>
            </div>
        </asp:Panel>

        <!-- Enhanced data table panel with card styling -->
        <asp:Panel ID="pnlTable" runat="server" CssClass="data-section">
            <div class="data-header">
                <h2 style="margin: 0; color: #2c3e50;">📋 Branch List</h2>
            </div>

            <!-- Enhanced filter section with multiple search boxes for Branch, Contact Person, City -->
            <div class="filter-section card-filter">
                <div class="filter-group">
                    <label for="txtSearchBranch">
                        <span style="font-size: 18px;">🏢</span> Search by Branch
                    </label>
                    <asp:TextBox ID="txtSearchBranch" runat="server" CssClass="filter-control" placeholder="Enter branch name..."></asp:TextBox>
                </div>

                <div class="filter-group">
                    <label for="txtSearchContactPerson">
                        <span style="font-size: 18px;">👤</span> Search by Contact Person
                    </label>
                    <asp:TextBox ID="txtSearchContactPerson" runat="server" CssClass="filter-control" placeholder="Enter contact person name..."></asp:TextBox>
                </div>

                <div class="filter-group">
                    <label for="txtSearchCity">
                        <span style="font-size: 18px;">🏙️</span> Search by City
                    </label>
                    <asp:TextBox ID="txtSearchCity" runat="server" CssClass="filter-control" placeholder="Enter city name..."></asp:TextBox>
                </div>

                <div style="display: flex; gap: 10px; align-items: flex-end;">
                    <asp:Button ID="btnSearch" runat="server" Text="🔍 Search" CssClass="btn btn-sm btn-primary" OnClick="btnSearch_Click" />
                    <asp:Button ID="btnReset" runat="server" Text="↻ Reset" CssClass="btn btn-sm btn-secondary" OnClick="btnReset_Click" CausesValidation="false" />
                </div>
            </div>

            <!-- Data statistics cards -->
            <div class="data-stats" style="margin-bottom: 25px;">
                <div class="stat-card">
                    <div class="stat-icon">📊</div>
                    <div class="stat-content">
                        <div class="stat-number" id="totalBranches" runat="server">0</div>
                        <div class="stat-label">Total Branches</div>
                    </div>
                </div>
            </div>

            <div class="table-responsive">
                <asp:GridView ID="gvBranches" runat="server" CssClass="data-table" AutoGenerateColumns="false" AllowPaging="true" PageSize="10" OnPageIndexChanging="gvBranches_PageIndexChanging" OnRowCommand="gvBranches_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="BranchID" HeaderText="ID" ItemStyle-CssClass="text-center" />
                        <asp:BoundField DataField="BranchName" HeaderText="Branch Name" ItemStyle-CssClass="branch-name-cell" />
                        <asp:BoundField DataField="City" HeaderText="City" />
                        <asp:BoundField DataField="State" HeaderText="State" />
                        <asp:BoundField DataField="ContactPerson" HeaderText="Contact Person" />
                        <asp:BoundField DataField="PhoneNumber" HeaderText="Phone" ItemStyle-CssClass="text-center" />
                        <asp:BoundField DataField="Landline" HeaderText="Landline" ItemStyle-CssClass="text-center" />
                        <asp:BoundField DataField="MobileNo" HeaderText="Mobile No." ItemStyle-CssClass="text-center" />
                        <asp:BoundField DataField="EmailId" HeaderText="Email" />
                        <asp:BoundField DataField="Status" HeaderText="Status" ItemStyle-CssClass="text-center" />
                       
                        <asp:TemplateField HeaderText="Actions" ItemStyle-CssClass="text-center">
                            <ItemTemplate>
                                <div class="action-buttons">
                                    <asp:LinkButton ID="lnkEdit" Visible='<%# CanEditBank() %>'  runat="server" CommandName="EditRecord" CommandArgument='<%# Eval("BranchID") %>' CssClass="btn-action btn-edit" ToolTip="Edit Branch">✎ Edit</asp:LinkButton>
                                   <asp:LinkButton ID="lnkDelete" Visible='<%# CanDeleteBank() %>' runat="server" CommandName="DeleteRecord" CommandArgument='<%# Eval("BranchID") %>' CssClass="btn-action btn-delete" ToolTip="Delete Branch" OnClientClick="return confirm('Are you sure you want to delete this branch?');">🗑️ Delete</asp:LinkButton>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataTemplate>
                        <div class="empty-message" style="padding: 40px; text-align: center; color: #7f8c8d;">
                            <p style="font-size: 18px; margin-bottom: 10px;">📭 No branches found</p>
                            <asp:LinkButton ID="lnkAddFromEmpty" runat="server" OnClick="btnAddNew_Click" CssClass="btn btn-primary">Add a new branch</asp:LinkButton>
                        </div>
                    </EmptyDataTemplate>
                    <PagerStyle CssClass="pagination" />
                </asp:GridView>
            </div>
        </asp:Panel>
    </div>
</asp:Content>
