<%@ Page Title="Stock Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Stock.aspx.cs" Inherits="LoanManagementSystem.Stock" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        /* ===== PAGE WRAPPER ===== */
        .stock-wrapper {
            padding: 1.5rem;
            background: #f0f2f5;
            min-height: 100vh;
        }

        /* ===== PAGE HEADER ===== */
        .page-header {
            background: linear-gradient(135deg, #1e3a5f 0%, #2d6a9f 100%);
            border-radius: 12px;
            padding: 1.5rem 2rem;
            margin-bottom: 1.5rem;
            color: #fff;
            box-shadow: 0 4px 15px rgba(30,58,95,0.3);
        }
        .page-title {
            font-size: 1.8rem;
            font-weight: 700;
            margin: 0;
            letter-spacing: 0.5px;
        }
        .page-subtitle {
            margin: 0.25rem 0 0;
            opacity: 0.8;
            font-size: 0.9rem;
        }

        /* ===== SUMMARY CARDS ===== */
        .summary-row {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 1rem;
            margin-bottom: 1.5rem;
        }
        @media (max-width: 992px) { .summary-row { grid-template-columns: repeat(2,1fr); } }
        @media (max-width: 576px)  { .summary-row { grid-template-columns: 1fr; } }

        .stat-card {
            background: #fff;
            border-radius: 12px;
            padding: 1.25rem 1.5rem;
            display: flex;
            align-items: center;
            gap: 1rem;
            box-shadow: 0 2px 8px rgba(0,0,0,0.07);
            border-left: 5px solid transparent;
            transition: transform 0.25s ease, box-shadow 0.25s ease;
            opacity: 0;
            animation: fadeSlideUp 0.5s forwards;
        }
        .stat-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.12);
        }
        .stat-card.blue  { border-left-color: #2d6a9f; }
        .stat-card.red   { border-left-color: #dc3545; }
        .stat-card.amber { border-left-color: #fd7e14; }
        .stat-card.green { border-left-color: #28a745; }

        .stat-icon {
            width: 52px; height: 52px;
            border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.4rem;
            flex-shrink: 0;
        }
        .stat-icon.blue  { background: #e8f0fe; color: #2d6a9f; }
        .stat-icon.red   { background: #fde8ea; color: #dc3545; }
        .stat-icon.amber { background: #fff3e0; color: #fd7e14; }
        .stat-icon.green { background: #e8f5e9; color: #28a745; }

        .stat-info .stat-label {
            font-size: 0.75rem;
            color: #8892a4;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.6px;
        }
        .stat-info .stat-value {
            font-size: 1.7rem;
            font-weight: 800;
            line-height: 1.1;
            color: #1a2332;
            margin-top: 2px;
        }

        /* ===== FILTER CARD ===== */
        .filter-card {
            background: #fff;
            border-radius: 12px;
            padding: 1.25rem 1.5rem;
            margin-bottom: 1.5rem;
            box-shadow: 0 2px 8px rgba(0,0,0,0.07);
            animation: fadeSlideUp 0.5s 0.15s forwards;
            opacity: 0;
        }
        .filter-card .form-label {
            font-size: 0.8rem;
            font-weight: 600;
            color: #495057;
            text-transform: uppercase;
            letter-spacing: 0.4px;
            margin-bottom: 0.4rem;
        }
        .filter-card .form-control,
        .filter-card .form-select {
            border-radius: 8px;
            border: 1.5px solid #dee2e6;
            font-size: 0.9rem;
            transition: border-color 0.2s, box-shadow 0.2s;
        }
        .filter-card .form-control:focus,
        .filter-card .form-select:focus {
            border-color: #2d6a9f;
            box-shadow: 0 0 0 3px rgba(45,106,159,0.15);
        }
        .btn-reset {
            background: #f8f9fa;
            border: 1.5px solid #dee2e6;
            color: #495057;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.88rem;
            transition: all 0.2s;
        }
        .btn-reset:hover {
            background: #e9ecef;
            border-color: #adb5bd;
        }

        /* ===== TABLE CARD ===== */
        .table-card {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.07);
            overflow: hidden;
            animation: fadeSlideUp 0.5s 0.25s forwards;
            opacity: 0;
        }
        .table-card-header {
            background: linear-gradient(90deg, #1e3a5f, #2d6a9f);
            padding: 1rem 1.5rem;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .table-card-header h5 {
            color: #fff;
            margin: 0;
            font-weight: 700;
            font-size: 1rem;
            letter-spacing: 0.3px;
        }
        .table-card-header .record-count {
            background: rgba(255,255,255,0.2);
            color: #fff;
            border-radius: 20px;
            padding: 2px 12px;
            font-size: 0.8rem;
            font-weight: 600;
        }

        /* ===== GRIDVIEW TABLE ===== */
        .data-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 0.875rem;
        }
        .data-table thead th {
            background: #f8fafc;
            color: #374151;
            font-weight: 700;
            font-size: 0.78rem;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            padding: 0.85rem 1rem;
            border-bottom: 2px solid #e5e7eb;
            white-space: nowrap;
        }
        .data-table tbody tr {
            border-bottom: 1px solid #f0f2f5;
            transition: background 0.15s;
            animation: rowFadeIn 0.4s ease forwards;
            opacity: 0;
        }
        .data-table tbody tr:nth-child(even) { background: #fafbfc; }
        .data-table tbody tr:hover { background: #eef4fb !important; }

        .data-table td {
            padding: 0.75rem 1rem;
            color: #374151;
            vertical-align: middle;
        }
        /* stagger row animations */
        .data-table tbody tr:nth-child(1)  { animation-delay: 0.05s; }
        .data-table tbody tr:nth-child(2)  { animation-delay: 0.10s; }
        .data-table tbody tr:nth-child(3)  { animation-delay: 0.15s; }
        .data-table tbody tr:nth-child(4)  { animation-delay: 0.20s; }
        .data-table tbody tr:nth-child(5)  { animation-delay: 0.25s; }
        .data-table tbody tr:nth-child(6)  { animation-delay: 0.30s; }
        .data-table tbody tr:nth-child(7)  { animation-delay: 0.35s; }
        .data-table tbody tr:nth-child(8)  { animation-delay: 0.40s; }
        .data-table tbody tr:nth-child(n+9) { animation-delay: 0.45s; }

        /* item code pill */
        .item-code-pill {
            background: #e8f0fe;
            color: #1a56db;
            border-radius: 6px;
            padding: 2px 8px;
            font-size: 0.78rem;
            font-weight: 700;
            font-family: monospace;
        }
        /* category badge */
        .cat-badge {
            background: #f0fdf4;
            color: #166534;
            border: 1px solid #bbf7d0;
            border-radius: 20px;
            padding: 2px 10px;
            font-size: 0.78rem;
            font-weight: 600;
        }
        /* price cell */
        .price-cell {
            font-weight: 700;
            color: #1e3a5f;
        }
        /* quantity cells */
        .qty-cell {
            font-weight: 600;
            text-align: center;
        }
        /* stock badges */
        .badge-stock {
            padding: 0.35rem 0.75rem;
            border-radius: 20px;
            font-size: 0.78rem;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }
        .badge-stock.out  { background: #fde8ea; color: #b91c1c; border: 1px solid #fca5a5; }
        .badge-stock.low  { background: #fff3e0; color: #92400e; border: 1px solid #fcd34d; }
        .badge-stock.in   { background: #e8f5e9; color: #166534; border: 1px solid #86efac; }

        /* empty state */
        .empty-state {
            padding: 3rem;
            text-align: center;
        }
        .empty-state i {
            font-size: 3rem;
            color: #dee2e6;
            margin-bottom: 1rem;
        }
        .empty-state p {
            color: #6c757d;
            font-size: 1rem;
        }

        /* ===== ALERT ===== */
        .alert {
            border-radius: 10px;
            font-size: 0.9rem;
            margin-bottom: 1rem;
        }

        /* ===== ANIMATIONS ===== */
        @keyframes fadeSlideUp {
            from { opacity: 0; transform: translateY(18px); }
            to   { opacity: 1; transform: translateY(0); }
        }
        @keyframes rowFadeIn {
            from { opacity: 0; transform: translateX(-8px); }
            to   { opacity: 1; transform: translateX(0); }
        }
        @keyframes pulse {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.6; }
        }

        /* ===== RESPONSIVE ===== */
        @media (max-width: 768px) {
            .stock-wrapper { padding: 0.75rem; }
            .page-title { font-size: 1.3rem; }
            .data-table thead th, .data-table td { padding: 0.6rem 0.5rem; font-size: 0.78rem; }
        }
    </style>

    <div class="stock-wrapper">

        <!-- Page Header -->
        <div class="page-header d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div>
                <h1 class="page-title"><i class="fas fa-boxes me-2"></i>Stock Management</h1>
                <p class="page-subtitle">Monitor inventory levels, sales quantities and stock status</p>
            </div>
        </div>

        <!-- Alert -->
        <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-dismissible fade show" role="alert">
            <asp:Label ID="lblMessage" runat="server"></asp:Label>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </asp:Panel>

        <!-- Summary Cards -->
        <div class="summary-row">
            <div class="stat-card blue" style="animation-delay:0.05s">
                <div class="stat-icon blue"><i class="fas fa-cubes"></i></div>
                <div class="stat-info">
                    <div class="stat-label">Total Items</div>
                    <div class="stat-value"><asp:Label ID="lblTotalItems" runat="server">0</asp:Label></div>
                </div>
            </div>
            <div class="stat-card red" style="animation-delay:0.10s">
                <div class="stat-icon red"><i class="fas fa-times-circle"></i></div>
                <div class="stat-info">
                    <div class="stat-label">Out of Stock</div>
                    <div class="stat-value"><asp:Label ID="lblOutOfStock" runat="server">0</asp:Label></div>
                </div>
            </div>
            <div class="stat-card amber" style="animation-delay:0.15s">
                <div class="stat-icon amber"><i class="fas fa-exclamation-triangle"></i></div>
                <div class="stat-info">
                    <div class="stat-label">Low Stock</div>
                    <div class="stat-value"><asp:Label ID="lblLowStock" runat="server">0</asp:Label></div>
                </div>
            </div>
          <%--  <div class="stat-card green" style="animation-delay:0.20s">
                <div class="stat-icon green"><i class="fas fa-rupee-sign"></i></div>
                <div class="stat-info">--%>
                   <%-- <div class="stat-label">Total Stock Value</div>--%>
                    <%--<div class="stat-value"><asp:Label ID="lblStockValue" Visible="false" runat="server">₹0</asp:Label></div>
                </div>
            </div>--%>
        </div>

        <!-- Filter Panel -->
        <div class="filter-card">
            <div class="row g-3 align-items-end">
                <div class="col-md-4 col-sm-6">
                    <label class="form-label"><i class="fas fa-search me-1"></i>Search Item</label>
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control"
                        Placeholder="Item code or name..." AutoPostBack="true"
                        OnTextChanged="txtSearch_TextChanged"></asp:TextBox>
                </div>
                <div class="col-md-3 col-sm-6">
                    <label class="form-label"><i class="fas fa-tag me-1"></i>Category</label>
                    <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select"
                        AutoPostBack="true" OnSelectedIndexChanged="ddlCategory_SelectedIndexChanged">
                        <asp:ListItem Value="">-- All Categories --</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="col-md-3 col-sm-6">
                    <label class="form-label"><i class="fas fa-filter me-1"></i>Stock Status</label>
                    <asp:DropDownList ID="ddlStockStatus" runat="server" CssClass="form-select"
                        AutoPostBack="true" OnSelectedIndexChanged="ddlStockStatus_SelectedIndexChanged">
                        <asp:ListItem Value="">-- All Status --</asp:ListItem>
                        <asp:ListItem Value="InStock">✅ In Stock</asp:ListItem>
                        <asp:ListItem Value="LowStock">⚠️ Low Stock</asp:ListItem>
                        <asp:ListItem Value="OutOfStock">❌ Out of Stock</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="col-md-2 col-sm-6">
                    <button type="button" class="btn btn-reset w-100" onclick="location.reload()">
                        <i class="fas fa-redo me-1"></i> Reset
                    </button>
                </div>
            </div>
        </div>

        <!-- Stock Table -->
        <div class="table-card">
            <div class="table-card-header">
                <h5><i class="fas fa-table me-2"></i>Current Stock Levels</h5>
                <span class="record-count" id="rowCount">Loading...</span>
            </div>
            <div class="table-responsive">
                <asp:GridView ID="gvStock" runat="server" CssClass="data-table"
                    AutoGenerateColumns="false" DataKeyNames="Id"
                    OnRowDataBound="gvStock_RowDataBound">
                    <Columns>
                        <asp:TemplateField HeaderText="#" ItemStyle-Width="40px">
                            <ItemTemplate><%# Container.DataItemIndex + 1 %></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Item Code">
                            <ItemTemplate>
                                <span class="item-code-pill"><%# Eval("ItemCode") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="ItemName" HeaderText="Item Name" />
                        <asp:BoundField DataField="ItemModelNumber" HeaderText="ItemModelNumber" />
                        <asp:TemplateField HeaderText="Category">
                            <ItemTemplate>
                                <span class="cat-badge"><%# Eval("CategoryName") ?? "N/A" %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="HSNCode"      HeaderText="HSN Code"  NullDisplayText="—" />
                        <asp:BoundField DataField="SupplierName" HeaderText="Supplier"  NullDisplayText="N/A" />
                        <asp:TemplateField HeaderText="Price (₹)" ItemStyle-CssClass="price-cell">
                            <ItemTemplate>₹<%# String.Format("{0:N2}", Eval("Price")) %></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Total Stock" ItemStyle-CssClass="qty-cell" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate><%# Eval("TotalStock") ?? 0 %></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Sales Qty" ItemStyle-CssClass="qty-cell" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate><%# Eval("SalesQty") ?? 0 %></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Sales Amount (₹)" ItemStyle-CssClass="price-cell">
                            <ItemTemplate>₹<%# String.Format("{0:N2}", Eval("SalesAmount") ?? 0) %></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Remaining" ItemStyle-CssClass="qty-cell" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate><%# Eval("RemainingStock") ?? 0 %></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Status" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblStatus" runat="server"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataTemplate>
                        <div class="empty-state">
                            <i class="fas fa-box-open d-block"></i>
                            <p>No stock items found matching your filters.</p>
                        </div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </div>
        </div>

    </div>

    <script>
        // Update row count badge
        window.addEventListener('load', function () {
            var tbl = document.querySelector('.data-table tbody');
            var count = tbl ? tbl.querySelectorAll('tr').length : 0;
            var badge = document.getElementById('rowCount');
            if (badge) badge.textContent = count + ' Record' + (count !== 1 ? 's' : '');
        });
    </script>

</asp:Content>
