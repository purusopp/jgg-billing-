<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="LoanManagementSystem.Login" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Login - JGG VENTURES</title>
    <link href="Content/Site.css" rel="stylesheet" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<link rel="icon" href="logo.jpeg">

    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
     
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f5f5;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        .login-wrapper {
            display: flex;
            flex: 1;
            height: calc(100vh - 70px);
        }

        .login-sidebar {
            background: #6b7f3e;
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 40px;
            color: white;
            position: relative;
            overflow: hidden;
        }

        .login-sidebar::before {
            content: '';
            position: absolute;
            width: 300px;
            height: 300px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            top: 20px;
            right: 20px;
            animation: float 6s ease-in-out infinite;
        }

        .login-sidebar::after {
            content: '';
            position: absolute;
            width: 200px;
            height: 200px;
            background: rgba(255, 255, 255, 0.08);
            border-radius: 50%;
            bottom: 30px;
            left: 30px;
            animation: float 8s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% {
                transform: translateY(0px);
            }
            50% {
                transform: translateY(20px);
            }
        }

        .sidebar-content {
            text-align: center;
            z-index: 2;
            animation: slideInLeft 0.8s ease-out;
        }

        .sidebar-logo {
            width: 125px;
            height: 125px;
            background: white;
           /* border-radius: 35%;*/
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 30px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.2);
            animation: scaleIn 0.8s ease-out;
        }

        .sidebar-logo img {
            width: 120px;
            height: 90px;
           
        }

        .sidebar-content h1 {
            font-size: 40px;
            font-weight: 700;
            animation:scaleIn 1.8s ease-in;
            margin-bottom: 10px;
            letter-spacing: 1px;
            text-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
             font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .sidebar-content p {
            font-size: 20px;
            opacity: 0.95;
            font-weight: 300;
             animation:scaleIn 1.8s ease-in;
            letter-spacing: 0.5px;
             font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        @keyframes slideInLeft {
            from {
                opacity: 0;
                transform: translateX(-50px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        @keyframes scaleIn {
            from {
                opacity: 0;
                transform: scale(0.8);
            }
            to {
                opacity: 1;
                transform: scale(1);
            }
        }

        .login-content {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px;
            background: white;
        }

        .login-form-wrapper {
            width: 100%;
            max-width: 420px;
            animation: slideInRight 0.8s ease-out;
        }

        @keyframes slideInRight {
            from {
                opacity: 0;
                transform: translateX(50px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        .login-form {
            background: white;
            border-radius: 20px;
            padding: 50px;
             animation:scaleIn 1.8s ease-in;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
        }

        .form-group {
            margin-bottom: 24px;
        }

        .form-group label {
            display: block;
            margin-bottom: 10px;
            color: #333;
             animation:scaleIn 1.8s ease-in;
            font-weight: 600;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .form-group label i {
            color:#2452bd;
             animation:scaleIn 1.8s ease-in;
            font-size: 16px;
        }

        .form-control, select {
            width: 100%;
            padding: 14px 16px;
            border: 2px solid #e8e8e8;
            border-radius: 8px;
             animation:scaleIn 1.8s ease-in;
            font-size: 14px;
            transition: all 0.3s ease;
            background: white;
        }

        .form-control:focus, select:focus {
            outline: none;
            border-color: #2452bd;
             animation:scaleIn 1.8s ease-in;
            box-shadow: 0 0 0 4px rgba(255, 107, 53, 0.1);
        }

        .form-info {
            background: #fff5f0;
            padding: 10px 12px;
            border-radius: 6px;
            font-size: 12px;
            color: #666;
            margin-top: 8px;
             animation:scaleIn 1.8s ease-in;
            border-left: 3px solid #FF6B35;
        }

        .btn-login {
            width: 100%;
            padding: 14px;
            background: #2452bd;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            text-transform: uppercase;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 20px;
             animation:scaleIn 1.8s ease-in;
            letter-spacing: 0.5px;
            box-shadow: 0 4px 16px rgba(255, 107, 53, 0.2);
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 24px rgba(255, 107, 53, 0.3);
        }

        .btn-login:active {
            transform: translateY(0);
             animation:scaleIn 1.8s ease-in;
        }

        .alert {
            padding: 14px 16px;
            border-radius: 8px;
            margin-bottom: 20px;
            border-left: 4px solid;
            animation: slideInUp 0.4s ease-out;
        }

        .alert-danger {
            background-color: #FFE5E5;
            color: #C33;
            border-left-color: #C33;
        }

        .alert-success {
            background-color: #E5FFE5;
            color: #3C3;
            border-left-color: #3C3;
        }

        .security-badge {
            text-align: center;
            margin-top: 25px;
            padding-top: 20px;
            border-top: 2px solid #e8e8e8;
            font-size: 12px;
            color: #999;
            display: flex;
            justify-content: center;
            gap: 12px;
        }

        .login-footer {
            background: #f5f5f5;
            padding: 20px;
            text-align: center;
            font-size: 15px;
            color: #666;
            border-top: 1px solid #e0e0e0;
        }

        .login-footer a {
            color:#2452bd;
            text-decoration: none;
            font-weight: 600;
        }

        .login-footer a:hover {
            text-decoration: underline;
        }

        @keyframes slideInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @media (max-width: 768px) {
            .login-wrapper {
                flex-direction: column;
                height: auto;
            }

            .login-sidebar {
                padding: 30px 20px;
                min-height: 250px;
            }

            .sidebar-content h1 {
                font-size: 28px;
            }

            .sidebar-content p {
                font-size: 14px;
            }

            .login-content {
                padding: 30px 20px;
            }

            .login-form {
                padding: 30px 20px;
            }

            .login-form-wrapper {
                max-width: 100%;
            }
        }

        @media (max-width: 480px) {
            .login-sidebar {
                padding: 20px;
            }

            .sidebar-content h1 {
                font-size: 24px;
            }

            .login-form {
                padding: 20px;
            }

            .form-group label {
                font-size: 12px;
            }

            .btn-login {
                padding: 12px;
                font-size: 14px;
            }

            .login-footer {
                font-size: 11px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-wrapper">
            <!-- Left Sidebar with Branding -->
            <div class="login-sidebar">
                <div class="sidebar-content">
                    <div class="sidebar-logo">
                        <img src="logo.jpeg" alt="Magma Capital Logo" />
                    </div>
                    <h1>JGG VENTURES</h1>
                    <p> MANGEMENT SYSTEM</p>
                </div>
            </div>

            <!-- Right Content - Login Form -->
            <div class="login-content">
                <div class="login-form-wrapper">
                    <div class="login-form">
                        <!-- Error Message Panel -->
                        <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-danger">
                            <asp:Label ID="lblMessage" runat="server"></asp:Label>
                        </asp:Panel>
                        <asp:Label ID="lblStats" runat="server"></asp:Label>
                        <asp:Label ID="Label2" runat="server"></asp:Label>
                        <!-- Branch Selection -->
                        <div class="form-group">
                            <label for="ddlBranch"><i class="fas fa-code-branch"></i>BRANCH <span style="color: #FF6B35;">*</span></label>
                            <asp:DropDownList ID="ddlBranch" runat="server" CssClass="form-control" 
                                OnSelectedIndexChanged="ddlBranch_SelectedIndexChanged" AutoPostBack="true">
                                <asp:ListItem Text="-- Select Branch --" Value="0"></asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvBranch" runat="server" ControlToValidate="ddlBranch" 
                                InitialValue="0" ErrorMessage="Branch is required" ForeColor="#FF6B35" Display="Dynamic"></asp:RequiredFieldValidator>
                            <div class="form-info">Select your branch to login</div>
                        </div>

                        <!-- Username Field -->
                        <div class="form-group">
                            <label for="txtUsername"><i class="fas fa-at"></i>USERNAME <span style="color: #FF6B35;">*</span></label>
                            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter your username"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" 
                                ErrorMessage="Username is required" ForeColor="#FF6B35" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <!-- Password Field -->
                        <div class="form-group">
                            <label for="txtPassword"><i class="fas fa-lock"></i>PASSWORD <span style="color: #FF6B35;">*</span></label>
                            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter your password"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" 
                                ErrorMessage="Password is required" ForeColor="#FF6B35" Display="Dynamic"></asp:RequiredFieldValidator>
                            <div class="form-info">Keep your password secure</div>
                        </div>

                        <!-- Login Button -->
                        <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn-login" OnClick="btnLogin_Click" />

                        <!-- Security Badge -->
                        <div class="security-badge">
                            <span>🔒 Secure Login</span>
                            <span>✓ Verified Branch</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Footer -->
        <div class="login-footer">
            © <%: DateTime.Now.Year %> JGG VENTURES   All rights reserved.  | <a href="https://kalpavrukshaits.com/">Kalpavrükshā IT Solutions</a> | <a href="#">Terms of Service</a>
        </div>
    </form>
</body>
</html>
