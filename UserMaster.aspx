<%@ Page Title="User Master" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UserMaster.aspx.cs" Inherits="LoanManagementSystem.UserMaster" %>




<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="form-container">
        <!-- Enhanced header with gradient background -->
        <div class="page-header gradient-header">
            <div class="header-left">
                <div class="header-icon">
                    <i class="fas fa-users-cog"></i>
                </div>
                <div class="header-content">
                    <h3>User Management</h3>
                    <p class="page-description">Manage system users and their access permissions</p>
                </div>
            </div>
            <div class="header-right">
                <asp:Button ID="btnAddNew" runat="server" Text="Add New User" CssClass="btn btn-success btn-add" OnClick="btnAddNew_Click">
                    
                </asp:Button>
            </div>
        </div>

        <!-- Filter Section with Card Design -->
        <div class="filter-section card-filter">
            <div class="filter-group">
                <label><i class="fas fa-code-branch"></i> Select Branch:</label>
                <asp:DropDownList ID="ddlBranchFilter" runat="server" CssClass="form-control filter-control" AutoPostBack="true" OnSelectedIndexChanged="ddlBranchFilter_SelectedIndexChanged">
                    <asp:ListItem Value="">All Branches</asp:ListItem>
                </asp:DropDownList>
            </div>
            <div class="filter-group">
                <label><i class="fas fa-search"></i> Search Users:</label>
                <div class="search-box">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control search-input" placeholder="Search by name, username, email..." AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"></asp:TextBox>
                    <i class="fas fa-search search-icon"></i>
                </div>
            </div>
        </div>

        <!-- Message Alert -->
        <asp:Panel ID="pnlMessage" runat="server" Visible="false">
            <asp:Label ID="lblMessage" runat="server"></asp:Label>
        </asp:Panel>

        <!-- Card-based Form Panel -->
        <asp:Panel ID="pnlForm" runat="server" Visible="false" CssClass="form-card-container">
            <div class="card-form">
                <div class="form-card-header">
                    <div class="form-title-section">
                        <div class="form-icon">
                            <i class="fas fa-user-plus"></i>
                        </div>
                        <h4><asp:Label ID="lblFormTitle" runat="server" Text="Add New User"></asp:Label></h4>
                    </div>
                    <asp:LinkButton ID="btnCloseForm" runat="server" CssClass="close-btn" OnClick="btnCancel_Click" CausesValidation="false">
                        <i class="fas fa-times"></i>
                    </asp:LinkButton>
                </div>
                
                <asp:HiddenField ID="hfUserId" runat="server" />
                
                <div class="card-divider"></div>
                
                <div class="form-content">
                    <!-- Row 1: Name and Username -->
                    <div class="form-row">
                        <div class="form-group form-group-medium">
                            <label class="required"><i class="fas fa-user"></i> Full Name</label>
                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control input-icon" placeholder="Enter full name"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" 
                                ErrorMessage="Name is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        
                        <div class="form-group form-group-medium">
                            <label class="required"><i class="fas fa-at"></i> Username</label>
                            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control input-icon" placeholder="Enter username"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" 
                                ErrorMessage="Username is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="revUsername" runat="server" ControlToValidate="txtUsername"
                                ValidationExpression="^[a-zA-Z0-9_]{3,20}$" ErrorMessage="Username must be 3-30 characters"
                                ForeColor="Red" Display="Dynamic"></asp:RegularExpressionValidator>
                        </div>
                    </div>
                    
                    <!-- Row 2: Password and Branch -->
                    <div class="form-row">
                        <div class="form-group form-group-medium">
                            <label class="required"><i class="fas fa-lock"></i> Password</label>
                            <div class="password-input">
                                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control input-icon" placeholder="Enter password"></asp:TextBox>
                                <button type="button" class="password-toggle" onclick="togglePassword('txtPassword')">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>
                            <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" 
                                ErrorMessage="Password is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        
                        <div class="form-group form-group-medium">
                            <label class="required"><i class="fas fa-code-branch"></i> Branch</label>
                            <asp:DropDownList ID="ddlBranch" runat="server" CssClass="form-control input-icon">
                                <asp:ListItem Value="">Select Branch</asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvBranch" runat="server" ControlToValidate="ddlBranch" 
                                ErrorMessage="Branch is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                    </div>
                    
                    <!-- Row 3: User Type, Status, Email -->
                    <div class="form-row">
                        <div class="form-group form-group-small">
                            <label class="required"><i class="fas fa-shield-alt"></i> User Type</label>
                            <asp:DropDownList ID="ddlUserType" runat="server" CssClass="form-control input-icon">
                                <asp:ListItem Value="">Select Type</asp:ListItem>
                                <asp:ListItem Value="CEO">CEO</asp:ListItem>
                                <asp:ListItem Value="User" Selected="True">User</asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvUserType" runat="server" ControlToValidate="ddlUserType" 
                                ErrorMessage="User Type is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        
                        <div class="form-group form-group-small">
                            <label class="required"><i class="fas fa-toggle-on"></i> Status</label>
                            <asp:DropDownList ID="ddlActive" runat="server" CssClass="form-control input-icon">
                                <asp:ListItem Value="1" Selected="True">Active</asp:ListItem>
                                <asp:ListItem Value="0">Inactive</asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="form-group form-group-medium">
                            <label><i class="fas fa-envelope"></i> Email (Optional)</label>
                            <div class="email-input-group">
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control input-icon" placeholder="Enter email"></asp:TextBox>
                                <!-- Added Send OTP button for email verification -->
                                <asp:Button ID="btnSendOtp" runat="server" Text="Send OTP" CssClass="btn btn-info btn-sm" OnClick="btnSendOtp_Click" CausesValidation="false" />
                            </div>
                            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                                ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$" 
                                ErrorMessage="Invalid email" ForeColor="Red" Display="Dynamic"></asp:RegularExpressionValidator>
                        </div>
                    </div>

                   
                    <!-- New Email Verification Section -->
                    <div class="email-verification-section" id="divEmailVerification" runat="server" visible="false">
                        <div class="verification-header">
                            <h5><i class="fas fa-check-circle"></i> Email Verification</h5>
                            <small>Enter the OTP sent to your email address</small>
                        </div>
                        <div class="form-row">
                            <div class="form-group form-group-medium">
                                <label class="required"><i class="fas fa-key"></i> Enter OTP</label>
                                <asp:TextBox ID="txtOtp" runat="server" CssClass="form-control input-icon" placeholder="Enter 6-digit OTP" MaxLength="6"></asp:TextBox>
                                <asp:RegularExpressionValidator ID="revOtp" runat="server" ControlToValidate="txtOtp"
                                    ValidationExpression="^[0-9]{6}$" 
                                    ErrorMessage="OTP must be 6 digits" ForeColor="Red" Display="Dynamic"></asp:RegularExpressionValidator>
                            </div>
                           
                            <div class="form-group form-group-small">
                                <label>&nbsp;</label>
                                <asp:Button ID="btnCancelOtp" runat="server" Text="Cancel" CssClass="btn btn-secondary btn-md" OnClick="btnCancelOtp_Click" CausesValidation="false" />
                            </div>
                        </div>
                        <div class="verification-status" id="divVerificationStatus" runat="server" visible="false">
                            <asp:Label ID="lblVerificationStatus" runat="server"></asp:Label>
                        </div>
                    </div>
                </div>
                
                <div class="card-divider"></div>
                
                <div class="form-actions">
                    <asp:Button ID="btnSave" runat="server" Text="Save User" CssClass="btn btn-primary btn-lg" OnClick="btnSave_Click" />
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary btn-lg" OnClick="btnCancel_Click" CausesValidation="false" />
                </div>
            </div>
        </asp:Panel>

        <!-- Stats and Data Section -->
        <div class="data-section">
            <div class="data-header">
                <div class="data-stats">
                    <div class="stat-item stat-card fade-in-up">
                        <div class="stat-icon">
                            <i class="fas fa-users"></i>
                        </div>
                        <div class="stat-content">
                            <span class="stat-number"><asp:Label ID="lblTotalUsers" runat="server" Text="0"></asp:Label></span>
                            <span class="stat-label">Total Users</span>
                        </div>
                    </div>
                    <div class="stat-item stat-card fade-in-up">
                        <div class="stat-icon">
                            <i class="fas fa-check-circle"></i>
                        </div>
                        <div class="stat-content">
                            <span class="stat-number"><asp:Label ID="lblActiveUsers" runat="server" Text="0"></asp:Label></span>
                            <span class="stat-label">Active Users</span>
                        </div>
                    </div>
                    <div class="stat-item stat-card fade-in-up">
                        <div class="stat-icon">
                            <i class="fas fa-crown"></i>
                        </div>
                        <div class="stat-content">
                            <span class="stat-number"><asp:Label ID="lblAdminUsers" runat="server" Text="0"></asp:Label></span>
                            <span class="stat-label">Admin Users</span>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="table-responsive">
                <asp:GridView ID="gvUsers" runat="server" CssClass="data-table enhanced-table" AutoGenerateColumns="false" 
                    OnRowCommand="gvUsers_RowCommand" DataKeyNames="Id" EmptyDataText="No users found">
                    <Columns>
                        <asp:TemplateField HeaderText="ID" ItemStyle-Width="60px">
                            <ItemTemplate>
                                <span class="id-badge"><%# Eval("Id") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="User Details">
                            <ItemTemplate>
                                <div class="user-details">
                                    <div class="user-name"><i class="fas fa-user-circle"></i> <%# Eval("Name") %></div>
                                    <div class="user-username">@<%# Eval("Username") %></div>
                                    <div class="user-branch"><i class="fas fa-code-branch"></i> <%# Eval("BranchName", "{0}") %></div>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="User Type" ItemStyle-Width="100px">
                            <ItemTemplate>
                                <span class='user-type-badge <%# GetUserTypeCss(Eval("UserType").ToString()) %>'>
                                    <%# Eval("UserType") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Status" ItemStyle-Width="90px">
                            <ItemTemplate>
                                <span class='status-badge <%# Convert.ToInt32(Eval("IsActive")) == 1 ? "status-active" : "status-inactive" %>'>
                                    <i class='fas <%# Convert.ToInt32(Eval("IsActive")) == 1 ? "fa-check-circle" : "fa-times-circle" %>'></i>
                                    <%# Convert.ToInt32(Eval("IsActive")) == 1 ? "Active" : "Inactive" %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Actions" ItemStyle-Width="140px">
                            <ItemTemplate>
                                <div class="action-buttons">
                                    <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditUser" CommandArgument='<%# Eval("Id") %>' 
                                        CssClass="btn-action btn-edit" ToolTip="Edit User" Title="Edit">
                                        <i class="fas fa-edit"></i> Edit
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteUser" CommandArgument='<%# Eval("Id") %>' 
                                        CssClass="btn-action btn-delete" ToolTip="Delete User" Title="Delete"
                                        OnClientClick="return confirm('Are you sure you want to delete this user?');">
                                        <i class="fas fa-trash-alt"></i> Delete
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnToggleStatus" runat="server" CommandName="ToggleStatus" CommandArgument='<%# Eval("Id") %>' 
                                        CssClass='btn-action <%# Convert.ToInt32(Eval("IsActive")) == 1 ? "btn-deactivate" : "btn-activate" %>' 
                                        ToolTip='<%# Convert.ToInt32(Eval("IsActive")) == 1 ? "Deactivate" : "Activate" %>'>
                                        <i class='fas <%# Convert.ToInt32(Eval("IsActive")) == 1 ? "fa-user-slash" : "fa-user-check" %>'></i>
                                    </asp:LinkButton>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <script>
        function togglePassword(inputId) {
            const input = document.getElementById('<%= txtPassword.ClientID %>');
            const icon = event.target.closest('button').querySelector('i');

            if (input.type === 'password') {
                input.type = 'text';
                icon.className = 'fas fa-eye-slash';
            } else {
                input.type = 'password';
                icon.className = 'fas fa-eye';
            }
            event.preventDefault();
        }

        document.addEventListener('DOMContentLoaded', function () {
            const userTable = document.querySelector('.data-table');
            if (userTable) {
                userTable.querySelectorAll('tbody tr').forEach((row, index) => {
                    row.style.animationDelay = (index * 0.05) + 's';
                    row.classList.add('fade-in');
                });
            }
        });
    </script>
   <style>
        * {
            box-sizing: border-box;
        }

        .form-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 15px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        /* ===== HEADER ANIMATIONS ===== */
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 30px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 12px;
            margin-bottom: 25px;
            box-shadow: 0 8px 32px rgba(102, 126, 234, 0.2);
            animation: slideDownHeader 0.6s ease-out;
        }

        @keyframes slideDownHeader {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .header-left {
            display: flex;
            align-items: center;
            gap: 20px;
            flex: 1;
        }

        .header-icon {
            font-size: 40px;
            color: white;
            animation: bounce 2s infinite;
        }

        @keyframes bounce {
            0%, 100% {
                transform: translateY(0);
            }
            50% {
                transform: translateY(-10px);
            }
        }

        .header-content h3 {
            margin: 0;
            color: white;
            font-size: 28px;
            font-weight: 600;
        }

        .page-description {
            color: rgba(255, 255, 255, 0.9);
            margin: 8px 0 0;
            font-size: 14px;
        }

        .header-right {
            display: flex;
            gap: 10px;
        }

        .btn-add {
            background: white;
            color: #667eea;
            padding: 12px 24px;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        .btn-add:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
        }

        /* ===== FILTER SECTION ===== */
        .filter-section {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            padding: 25px;
            background: white;
            border-radius: 12px;
            margin-bottom: 25px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
            animation: fadeInUp 0.6s ease-out 0.1s both;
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

        .filter-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .filter-group label {
            font-weight: 600;
            color: #333;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .filter-control,
        .search-input {
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s ease;
            background: white;
        }

        .filter-control:focus,
        .search-input:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
            outline: none;
        }

        .search-box {
            position: relative;
            display: flex;
            align-items: center;
        }

        .search-icon {
            position: absolute;
            right: 15px;
            color: #999;
            pointer-events: none;
        }

        .search-input {
            padding-right: 40px;
            width: 100%;
        }

        /* ===== FORM CARD ===== */
        .form-card-container {
            display: block;
            animation: slideInForm 0.5s ease-out;
        }

        @keyframes slideInForm {
            from {
                opacity: 0;
                transform: scale(0.95) translateY(20px);
            }
            to {
                opacity: 1;
                transform: scale(1) translateY(0);
            }
        }

        .card-form {
            background: white;
            border-radius: 12px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.15);
            overflow: hidden;
            margin-bottom: 25px;
        }

        .form-card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 30px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .form-title-section {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .form-icon {
            font-size: 32px;
            animation: rotateIcon 0.6s ease-out;
        }

        @keyframes rotateIcon {
            from {
                transform: rotate(-180deg);
                opacity: 0;
            }
            to {
                transform: rotate(0);
                opacity: 1;
            }
        }

        .form-card-header h4 {
            margin: 0;
            font-size: 22px;
            font-weight: 600;
        }

        .close-btn {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: none;
            font-size: 24px;
            cursor: pointer;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s ease;
        }

        .close-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: rotate(90deg);
        }

        .card-divider {
            height: 2px;
            background: linear-gradient(90deg, #f0f0f0 0%, #e0e0e0 50%, #f0f0f0 100%);
        }

        .form-content {
            padding: 30px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 25px;
            margin-bottom: 20px;
            animation: fadeInUp 0.6s ease-out both;
        }

        .form-row:nth-child(2) {
            animation-delay: 0.1s;
        }

        .form-row:nth-child(3) {
            animation-delay: 0.2s;
        }

        .form-row:nth-child(4) {
            animation-delay: 0.3s;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .form-group label {
            font-weight: 600;
            color: #333;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .required::after {
            content: '*';
            color: #e74c3c;
            margin-left: 4px;
        }

        .form-control,
        .input-icon {
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
            font-family: inherit;
            transition: all 0.3s ease;
            background: white;
        }

        .form-control:focus,
        .input-icon:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
            outline: none;
            transform: translateY(-2px);
        }

        .password-input {
            position: relative;
            display: flex;
            align-items: center;
        }

        .password-toggle {
            position: absolute;
            right: 15px;
            background: none;
            border: none;
            color: #667eea;
            cursor: pointer;
            font-size: 18px;
            padding: 5px;
            transition: all 0.2s ease;
        }

        .password-toggle:hover {
            transform: scale(1.2);
        }

        .form-actions {
            display: flex;
            gap: 15px;
            padding-top: 20px;
            justify-content: center;
            animation: fadeInUp 0.6s ease-out 0.4s both;
        }

        .btn {
            padding: 12px 28px;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 14px;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
        }

        .btn-secondary {
            background: #f0f0f0;
            color: #333;
            border: 2px solid #e0e0e0;
        }

        .btn-secondary:hover {
            background: #e0e0e0;
            transform: translateY(-2px);
        }

        .btn-lg {
            padding: 14px 32px;
            font-size: 15px;
        }

        /* ===== MESSAGE ALERT ===== */
        .alert {
            padding: 15px 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            animation: slideInAlert 0.4s ease-out;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        @keyframes slideInAlert {
            from {
                opacity: 0;
                transform: translateX(-30px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        .alert-success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .alert-danger {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        .alert-warning {
            background: #fff3cd;
            color: #856404;
            border: 1px solid #ffeaa7;
        }

        .alert-info {
            background: #d1ecf1;
            color: #0c5460;
            border: 1px solid #bee5eb;
        }

        /* ===== STATS SECTION ===== */
        .data-section {
            animation: fadeInUp 0.6s ease-out 0.2s both;
        }

        .data-header {
            margin-bottom: 25px;
        }

        .data-stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }

        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            gap: 20px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            border-left: 4px solid #667eea;
            transition: all 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.12);
        }

        .stat-icon {
            font-size: 36px;
            color: #667eea;
            width: 60px;
            height: 60px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: rgba(102, 126, 234, 0.1);
            border-radius: 10px;
            animation: scaleIn 0.6s ease-out;
        }

        @keyframes scaleIn {
            from {
                transform: scale(0);
            }
            to {
                transform: scale(1);
            }
        }

        .stat-content {
            display: flex;
            flex-direction: column;
        }

        .stat-number {
            font-size: 32px;
            font-weight: 700;
            color: #333;
        }

        .stat-label {
            color: #999;
            font-size: 13px;
            font-weight: 500;
        }

        /* ===== TABLE STYLING ===== */
        .table-responsive {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            overflow: hidden;
            animation: fadeInUp 0.6s ease-out 0.3s both;
        }

        .data-table {
            width: 100%;
            border-collapse: collapse;
        }

        .data-table thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .data-table th {
            padding: 18px;
            text-align: left;
            font-weight: 600;
            font-size: 14px;
            border-bottom: 2px solid #f0f0f0;
        }

        .data-table td {
            padding: 15px 18px;
            border-bottom: 1px solid #f0f0f0;
        }

        .data-table tbody tr {
            transition: all 0.3s ease;
            animation: fadeIn 0.5s ease-out;
        }

        .data-table tbody tr:hover {
            background: #f8f9ff;
            transform: scale(1.01);
        }

        .id-badge {
            display: inline-block;
            padding: 6px 12px;
            background: #f0f0f0;
            border-radius: 6px;
            font-weight: 600;
            color: #667eea;
            font-size: 12px;
        }

        .user-details {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .user-name {
            font-weight: 600;
            color: #333;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .user-username {
            color: #999;
            font-size: 12px;
        }

        .user-branch {
            color: #667eea;
            font-size: 12px;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .user-type-badge {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .user-type-badge.ceo {
            background: #fff3cd;
            color: #856404;
        }

        .user-type-badge.user {
            background: #d1ecf1;
            color: #0c5460;
        }

        .status-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .status-active {
            background: #d4edda;
            color: #155724;
        }

        .status-inactive {
            background: #f8d7da;
            color: #721c24;
        }

        .action-buttons {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }

        .btn-action {
            padding: 6px 12px;
            border: none;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s ease;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            text-decoration: none;
        }

        .btn-edit {
            background: #e3f2fd;
            color: #1976d2;
        }

        .btn-edit:hover {
            background: #1976d2;
            color: white;
            transform: translateY(-2px);
        }

        .btn-delete {
            background: #ffebee;
            color: #c62828;
        }

        .btn-delete:hover {
            background: #c62828;
            color: white;
            transform: translateY(-2px);
        }

        .btn-activate {
            background: #e8f5e9;
            color: #2e7d32;
        }

        .btn-deactivate {
            background: #fff3e0;
            color: #f57c00;
        }

        /* ===== MOBILE RESPONSIVE ===== */
        @media (max-width: 768px) {
            .form-container {
                padding: 10px;
            }

            .page-header {
                flex-direction: column;
                text-align: center;
                padding: 20px;
                gap: 15px;
            }

            .header-left {
                flex-direction: column;
            }

            .header-icon {
                font-size: 32px;
            }

            .header-content h3 {
                font-size: 22px;
            }

            .page-description {
                font-size: 12px;
            }

            .filter-section {
                grid-template-columns: 1fr;
                padding: 15px;
            }

            .form-row {
                grid-template-columns: 1fr;
                gap: 15px;
                margin-bottom: 15px;
            }

            .form-content {
                padding: 20px;
            }

            .form-card-header {
                flex-direction: column;
                text-align: center;
                padding: 20px;
                gap: 15px;
            }

            .form-title-section {
                width: 100%;
                justify-content: center;
            }

            .form-card-header h4 {
                font-size: 18px;
            }

            .form-actions {
                flex-direction: column;
                gap: 10px;
            }

            .btn {
                width: 100%;
            }

            .data-stats {
                grid-template-columns: 1fr;
                gap: 15px;
            }

            .data-table {
                font-size: 13px;
            }

            .data-table th,
            .data-table td {
                padding: 10px 12px;
            }

            .action-buttons {
                flex-direction: column;
                gap: 6px;
            }

            .btn-action {
                width: 100%;
                justify-content: center;
            }

            .table-responsive {
                overflow-x: auto;
            }
        }

        @media (max-width: 480px) {
            .form-container {
                padding: 8px;
            }

            .page-header {
                padding: 15px;
            }

            .header-icon {
                font-size: 28px;
            }

            .header-content h3 {
                font-size: 18px;
            }

            .filter-section {
                padding: 12px;
                gap: 12px;
            }

            .form-content {
                padding: 15px;
            }

            .form-row {
                gap: 12px;
            }

            .form-group label {
                font-size: 13px;
            }

            .form-control,
            .input-icon,
            .filter-control,
            .search-input {
                padding: 10px 12px;
                font-size: 13px;
            }

            .btn {
                padding: 10px 20px;
                font-size: 13px;
            }

            .stat-card {
                padding: 15px;
                gap: 12px;
            }

            .stat-icon {
                font-size: 28px;
                width: 50px;
                height: 50px;
            }

            .stat-number {
                font-size: 24px;
            }

            .stat-label {
                font-size: 12px;
            }

            .data-table th,
            .data-table td {
                padding: 8px 10px;
                font-size: 12px;
            }

            .user-name {
                font-size: 13px;
            }

            .user-username,
            .user-branch {
                font-size: 11px;
            }
        }

        /* ===== VALIDATION ===== */
        .error-message {
            color: #e74c3c;
            font-size: 12px;
            margin-top: 5px;
            display: block;
            animation: slideIn 0.3s ease;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateX(-10px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        /* ===== CEO ONLY FIELD ===== */
        .ceo-only-field {
            position: relative;
            padding: 10px;
            border-radius: 6px;
            background: rgba(255, 193, 7, 0.08);
            border-left: 3px solid #ffc107;
        }

        .ceo-badge {
            display: inline-block;
            background: #ffc107;
            color: #000;
            padding: 2px 8px;
            border-radius: 4px;
            font-size: 10px;
            font-weight: 700;
            margin-left: 8px;
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0%, 100% {
                opacity: 1;
            }
            50% {
                opacity: 0.7;
            }
        }

        .fade-in {
            animation: fadeIn 0.6s ease-out;
        }

        .fade-in-up {
            animation: fadeInUp 0.6s ease-out;
        }
    </style>


   </asp:Content>  