<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="Dashboard.aspx.cs" Inherits="DashboardApp.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <link rel="stylesheet" href="~/Styles/Dashboard.css" />
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <div class="dashboard-container">
        <!-- Header with Dark Mode Toggle -->
        <div class="dashboard-header">
            <div class="header-content">
                <h1>Dashboard</h1>
                <p class="header-subtitle">Sales & Inventory Analytics</p>
            </div>
            <div class="header-actions">
                <span class="last-updated">Last updated: <asp:Label ID="lblLastUpdated" runat="server" Text="--:--"></asp:Label></span>
                <button class="dark-mode-toggle" onclick="toggleDarkMode()" title="Toggle Dark Mode">
                    <span class="toggle-icon">🌙</span>
                </button>
            </div>
        </div>

        <!-- KPI Cards Grid - Enhanced with Animations -->
        <div class="kpi-grid">
            <!-- Total Sales Card -->
            <div class="kpi-card kpi-card-large total-sales-card" style="animation-delay: 0.1s">
                <div class="card-header">
                    <div class="card-icon-wrapper primary">
                        <span class="card-icon">💰</span>
                    </div>
                    <div class="card-meta">
                        <span class="card-label">Total Sales</span>
                        <span class="card-period">All Time</span>
                    </div>
                </div>
                <div class="card-body">
                    <div class="card-value">
                        <asp:Label ID="lblTotalSales" runat="server" Text="₹0.00" CssClass="value-amount"></asp:Label>
                    </div>
                    <div class="card-analysis">
                        <span class="trend-badge success">📈 +12.5%</span>
                        <span class="trend-text">vs last month</span>
                    </div>
                </div>
                <div class="progress-bar">
                    <div class="progress-fill" style="width: 78%"></div>
                </div>
            </div>

            <!-- Today Sales Card -->
            <div class="kpi-card kpi-card-large today-sales-card" style="animation-delay: 0.15s">
                <div class="card-header">
                    <div class="card-icon-wrapper success">
                        <span class="card-icon">📊</span>
                    </div>
                    <div class="card-meta">
                        <span class="card-label">Today Sales</span>
                        <span class="card-period">Current Day</span>
                    </div>
                </div>
                <div class="card-body">
                    <div class="card-value">
                        <asp:Label ID="lblTodaySales" runat="server" Text="₹0.00" CssClass="value-amount"></asp:Label>
                    </div>
                    <div class="card-analysis">
                        <span class="trend-badge success">⬆️ +8.3%</span>
                        <span class="trend-text">vs yesterday</span>
                    </div>
                </div>
                <div class="progress-bar">
                    <div class="progress-fill" style="width: 65%"></div>
                </div>
            </div>

            <!-- Total Customers Card -->
            <div class="kpi-card kpi-card-medium total-customers-card" style="animation-delay: 0.2s">
                <div class="card-header">
                    <div class="card-icon-wrapper info">
                        <span class="card-icon">👥</span>
                    </div>
                    <div class="card-meta">
                        <span class="card-label">Total Customers</span>
                        <span class="card-period">Registered</span>
                    </div>
                </div>
                <div class="card-body">
                    <div class="card-value">
                        <asp:Label ID="lblTotalCustomers" runat="server" Text="0" CssClass="value-count"></asp:Label>
                    </div>
                    <div class="card-analysis">
                        <span class="trend-badge neutral">→ +5</span>
                        <span class="trend-text">New this month</span>
                    </div>
                </div>
            </div>

            <!-- Total Purchase Card -->
            <div class="kpi-card kpi-card-large total-purchase-card" style="animation-delay: 0.25s">
                <div class="card-header">
                    <div class="card-icon-wrapper warning">
                        <span class="card-icon">🛒</span>
                    </div>
                    <div class="card-meta">
                        <span class="card-label">Total Purchase</span>
                        <span class="card-period">All Time</span>
                    </div>
                </div>
                <div class="card-body">
                    <div class="card-value">
                        <asp:Label ID="lblTotalPurchase" runat="server" Text="₹0.00" CssClass="value-amount"></asp:Label>
                    </div>
                    <div class="card-analysis">
                        <span class="trend-badge success">📈 +15.2%</span>
                        <span class="trend-text">Increased spending</span>
                    </div>
                </div>
                <div class="progress-bar">
                    <div class="progress-fill" style="width: 82%"></div>
                </div>
            </div>

            <!-- Today Purchase Card -->
            <div class="kpi-card kpi-card-medium today-purchase-card" style="animation-delay: 0.3s">
                <div class="card-header">
                    <div class="card-icon-wrapper info">
                        <span class="card-icon">📥</span>
                    </div>
                    <div class="card-meta">
                        <span class="card-label">Today Purchase</span>
                        <span class="card-period">Current Day</span>
                    </div>
                </div>
                <div class="card-body">
                    <div class="card-value">
                        <asp:Label ID="lblTodayPurchase" runat="server" Text="₹0.00" CssClass="value-amount"></asp:Label>
                    </div>
                    <div class="card-analysis">
                        <span class="trend-badge success">⬆️ +6.1%</span>
                        <span class="trend-text">vs yesterday</span>
                    </div>
                </div>
            </div>

            <!-- Total Stock Card -->
            <div class="kpi-card kpi-card-medium total-stock-card" style="animation-delay: 0.35s">
                <div class="card-header">
                    <div class="card-icon-wrapper success">
                        <span class="card-icon">📦</span>
                    </div>
                    <div class="card-meta">
                        <span class="card-label">Total Stock</span>
                        <span class="card-period">Units Available</span>
                    </div>
                </div>
                <div class="card-body">
                    <div class="card-value">
                        <asp:Label ID="lblTotalStock" runat="server" Text="0" CssClass="value-count"></asp:Label>
                    </div>
                    <div class="card-analysis">
                        <span class="trend-badge success">✅ Healthy</span>
                        <span class="trend-text">Stock levels optimal</span>
                    </div>
                </div>
            </div>

            <!-- Low Stock Items Card - ALERT -->
            <div class="kpi-card kpi-card-medium remaining-stock-card alert-card" style="animation-delay: 0.4s">
                <div class="card-header">
                    <div class="card-icon-wrapper danger">
                        <span class="card-icon">⚠️</span>
                    </div>
                    <div class="card-meta">
                        <span class="card-label">Low Stock Items</span>
                        <span class="card-period">Action Required</span>
                    </div>
                </div>
                <div class="card-body">
                    <div class="card-value">
                        <asp:Label ID="lblRemainingStock" runat="server" Text="0" CssClass="value-count"></asp:Label>
                    </div>
                    <div class="card-analysis">
                        <span class="trend-badge danger">❌ Critical</span>
                        <span class="trend-text">Qty &lt; 10 units</span>
                    </div>
                </div>
                <div class="alert-pulse"></div>
            </div>
        </div>

        <!-- Analysis Cards Section -->
        <div class="analysis-grid">
            <!-- Sales Growth Card -->
            <div class="analysis-card growth-card" style="animation-delay: 0.45s">
                <div class="analysis-header">
                    <h4>Sales Growth</h4>
                    <span class="time-period">Q1 2024</span>
                </div>
                <div class="growth-visual">
                    <div class="growth-chart">
                        <div class="bar bar-1" style="height: 65%; animation-delay: 0.1s"></div>
                        <div class="bar bar-2" style="height: 78%; animation-delay: 0.15s"></div>
                        <div class="bar bar-3" style="height: 92%; animation-delay: 0.2s"></div>
                    </div>
                </div>
                <div class="analysis-footer">
                    <p>Q1: <strong>₹45,000</strong> vs Q4: ₹38,000</p>
                    <span class="growth-percent success">↑ 18.4%</span>
                </div>
            </div>

            <!-- Conversion Rate Card -->
            <div class="analysis-card conversion-card" style="animation-delay: 0.5s">
                <div class="analysis-header">
                    <h4>Conversion Rate</h4>
                    <span class="time-period">This Month</span>
                </div>
                <div class="conversion-visual">
                    <div class="circular-progress">
                        <svg viewBox="0 0 120 120">
                            <circle cx="60" cy="60" r="50" class="bg-circle"></circle>
                            <circle cx="60" cy="60" r="50" class="progress-circle" style="--percent: 68"></circle>
                        </svg>
                        <div class="percent-text">68%</div>
                    </div>
                </div>
                <div class="analysis-footer">
                    <p>Target: 70% | Current: 68%</p>
                    <span class="neutral-text">-2% from target</span>
                </div>
            </div>

            <!-- Average Order Value Card -->
            <div class="analysis-card aov-card" style="animation-delay: 0.55s">
                <div class="analysis-header">
                    <h4>Average Order Value</h4>
                    <span class="time-period">Last 30 Days</span>
                </div>
                <div class="aov-visual">
                    <div class="aov-value">₹2,450</div>
                    <div class="aov-bars">
                        <div class="mini-bar" style="width: 85%; animation-delay: 0.1s"></div>
                        <div class="mini-bar" style="width: 72%; animation-delay: 0.15s"></div>
                        <div class="mini-bar" style="width: 60%; animation-delay: 0.2s"></div>
                    </div>
                </div>
                <div class="analysis-footer">
                    <p>Previous 30 days: ₹2,180</p>
                    <span class="growth-percent success">↑ 12.4%</span>
                </div>
            </div>

            <!-- Inventory Turnover Card -->
            <div class="analysis-card turnover-card" style="animation-delay: 0.6s">
                <div class="analysis-header">
                    <h4>Inventory Turnover</h4>
                    <span class="time-period">Monthly</span>
                </div>
                <div class="turnover-visual">
                    <div class="turnover-gauge">
                        <div class="gauge-fill" style="width: 72%"></div>
                    </div>
                    <div class="turnover-text">
                        <span class="turnover-value">7.2x</span>
                        <span class="turnover-label">times/month</span>
                    </div>
                </div>
                <div class="analysis-footer">
                    <p>Industry avg: 6.5x</p>
                    <span class="success-text">+11% above avg</span>
                </div>
            </div>
        </div>

        <!-- Charts and Analytics Section -->
        <div class="charts-section">
            <!-- Daily Sales Chart -->
            <div class="chart-card" style="animation-delay: 0.65s">
                <div class="chart-header">
                    <div class="header-info">
                        <h3>📈 Daily Sales Trend</h3>
                        <p class="chart-subtitle">Last 30 days analysis</p>
                    </div>
                    <div class="chart-actions">
                        <button class="chart-btn" onclick="changeChartPeriod('7d')">7D</button>
                        <button class="chart-btn active" onclick="changeChartPeriod('30d')">30D</button>
                        <button class="chart-btn" onclick="changeChartPeriod('90d')">90D</button>
                    </div>
                </div>
                <div class="chart-container">
                    <canvas id="salesChart"></canvas>
                </div>
            </div>

            <!-- Monthly Sales Chart -->
            <div class="chart-card" style="animation-delay: 0.7s">
                <div class="chart-header">
                    <div class="header-info">
                        <h3>📊 Monthly Sales Overview</h3>
                        <p class="chart-subtitle">12-month comparison</p>
                    </div>
                    <div class="chart-actions">
                        <button class="chart-btn" onclick="changeChartType('line')">Line</button>
                        <button class="chart-btn active" onclick="changeChartType('bar')">Bar</button>
                    </div>
                </div>
                <div class="chart-container">
                    <canvas id="monthlyChart"></canvas>
                </div>
            </div>
        </div>

        <!-- Recent Sales Section -->
        <div class="recent-section" style="animation-delay: 0.75s">
            <div class="recent-header">
                <h3>📋 Recent Sales Transactions</h3>
                <a href="#" class="view-all-link">View All →</a>
            </div>

            <div class="table-responsive">
                <table class="recent-table">
                    <thead>
                        <tr>
                            <th>Invoice #</th>
                            <th>Date</th>
                            <th>Customer</th>
                            <th>Items</th>
                            <th>Amount</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptRecentSales" runat="server">
                            <ItemTemplate>
                                <tr class="recent-row" style="animation-delay: <%# Container.ItemIndex * 0.05 %>s">
                                    <td class="invoice-col">
                                        <span class="invoice-badge">
                                            <%# Eval("InvoiceNumber") %>
                                        </span>
                                    </td>
                                    <td class="date-col">
                                        <%# Eval("InvoiceDate", "{0:dd/MM/yyyy}") %>
                                    </td>
                                    <td class="customer-col">
                                        <span class="customer-name"><%# Eval("CustomerName") %></span>
                                    </td>
                                    <td class="items-col">
                                        <span class="items-badge">
                                            <%# Eval("ItemCount") %> items
                                        </span>
                                    </td>
                                    <td class="amount-col">
                                        <span class="amount-value">₹<%# Eval("TotalAmount", "{0:F2}") %></span>
                                    </td>
                                    <td class="status-col">
                                        <span class="status-badge completed">✓ Completed</span>
                                    </td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- Footer -->
        <div class="dashboard-footer">
            <p>Dashboard Auto-updates every 5 minutes | <span class="update-time">Last updated: <asp:Label ID="lblFooterUpdate" runat="server" Text="--:--"></asp:Label></span></p>
        </div>
    </div>

    <!-- Embedded CSS for Dashboard Styling -->
    <style>
        /* ============================================
           CUSTOM PROPERTIES & THEMING
           ============================================ */
        :root {
            --color-primary: #3b82f6;
            --color-success: #10b981;
            --color-warning: #f59e0b;
            --color-danger: #ef4444;
            --color-info: #06b6d4;
            --color-dark: #1f2937;
            --color-light: #f9fafb;
            --bg-primary: #ffffff;
            --bg-secondary: #f3f4f6;
            --text-primary: #111827;
            --text-secondary: #6b7280;
            --text-muted: #9ca3af;
            --border-color: #e5e7eb;
            --shadow-sm: 0 1px 2px 0 rgba(0, 0, 0, 0.05);
            --shadow-md: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            --shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
            --shadow-xl: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
            --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        body.dark-mode {
            --color-primary: #60a5fa;
            --bg-primary: #1f2937;
            --bg-secondary: #111827;
            --text-primary: #f3f4f6;
            --text-secondary: #d1d5db;
            --text-muted: #9ca3af;
            --border-color: #374151;
        }

        /* ============================================
           GLOBAL & BASE STYLES
           ============================================ */
        .dashboard-container {
            max-width: 1600px;
            margin: 0 auto;
            padding: 40px 30px;
            background: var(--bg-primary);
            min-height: 100vh;
        }

        /* ============================================
           HEADER SECTION
           ============================================ */
        .dashboard-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 50px;
            padding-bottom: 30px;
            border-bottom: 2px solid var(--border-color);
        }

        .header-content h1 {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--text-primary);
            margin: 0;
            letter-spacing: -0.5px;
        }

        .header-subtitle {
            color: var(--text-secondary);
            font-size: 1rem;
            margin: 5px 0 0 0;
        }

        .header-actions {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .last-updated {
            font-size: 0.9rem;
            color: var(--text-muted);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .dark-mode-toggle {
            background: var(--bg-secondary);
            border: 1px solid var(--border-color);
            border-radius: 8px;
            padding: 10px 15px;
            cursor: pointer;
            font-size: 1.2rem;
            transition: var(--transition);
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .dark-mode-toggle:hover {
            background: var(--color-primary);
            color: white;
            border-color: var(--color-primary);
        }

        /* ============================================
           KPI CARDS GRID
           ============================================ */
        .kpi-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 24px;
            margin-bottom: 40px;
        }

        .kpi-card {
            background: var(--bg-primary);
            border: 1px solid var(--border-color);
            border-radius: 12px;
            padding: 24px;
            transition: var(--transition);
            animation: slideIn 0.6s ease-out forwards;
            opacity: 0;
            transform: translateY(20px);
            cursor: pointer;
            position: relative;
            overflow: hidden;
        }

        @keyframes slideIn {
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .kpi-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, var(--color-primary), var(--color-info));
            transform: scaleX(0);
            transform-origin: left;
            transition: transform 0.3s ease;
        }

        .kpi-card:hover::before {
            transform: scaleX(1);
        }

        .kpi-card:hover {
            box-shadow: var(--shadow-lg);
            transform: translateY(-5px);
            border-color: var(--color-primary);
        }

        .kpi-card-large {
            grid-column: span 1;
        }

        .kpi-card-medium {
            grid-column: span 1;
        }

        .card-header {
            display: flex;
            align-items: center;
            gap: 16px;
            margin-bottom: 20px;
        }

        .card-icon-wrapper {
            width: 60px;
            height: 60px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
            font-weight: bold;
            position: relative;
        }

        .card-icon-wrapper.primary {
            background: rgba(59, 130, 246, 0.15);
            color: var(--color-primary);
        }

        .card-icon-wrapper.success {
            background: rgba(16, 185, 129, 0.15);
            color: var(--color-success);
        }

        .card-icon-wrapper.warning {
            background: rgba(245, 158, 11, 0.15);
            color: var(--color-warning);
        }

        .card-icon-wrapper.danger {
            background: rgba(239, 68, 68, 0.15);
            color: var(--color-danger);
        }

        .card-icon-wrapper.info {
            background: rgba(6, 182, 212, 0.15);
            color: var(--color-info);
        }

        .card-meta {
            display: flex;
            flex-direction: column;
            gap: 4px;
        }

        .card-label {
            font-weight: 600;
            color: var(--text-primary);
            font-size: 0.95rem;
        }

        .card-period {
            font-size: 0.85rem;
            color: var(--text-muted);
        }

        .card-body {
            margin-bottom: 16px;
        }

        .card-value {
            font-size: 2rem;
            font-weight: 700;
            color: var(--text-primary);
            margin-bottom: 12px;
            letter-spacing: -1px;
        }

        .value-amount, .value-count {
            background: linear-gradient(135deg, var(--color-primary), var(--color-info));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .card-analysis {
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }

        .trend-badge {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 0.85rem;
            font-weight: 600;
            white-space: nowrap;
        }

        .trend-badge.success {
            background: rgba(16, 185, 129, 0.15);
            color: var(--color-success);
        }

        .trend-badge.danger {
            background: rgba(239, 68, 68, 0.15);
            color: var(--color-danger);
        }

        .trend-badge.neutral {
            background: rgba(107, 114, 128, 0.15);
            color: var(--text-secondary);
        }

        .trend-text {
            font-size: 0.85rem;
            color: var(--text-muted);
        }

        .progress-bar {
            height: 6px;
            background: var(--bg-secondary);
            border-radius: 3px;
            overflow: hidden;
            margin-top: 16px;
        }

        .progress-fill {
            height: 100%;
            background: linear-gradient(90deg, var(--color-primary), var(--color-info));
            border-radius: 3px;
            animation: growWidth 1.5s cubic-bezier(0.4, 0, 0.2, 1);
        }

        @keyframes growWidth {
            from {
                width: 0 !important;
            }
        }

        .alert-card {
            border-color: rgba(239, 68, 68, 0.3) !important;
            background: linear-gradient(135deg, rgba(239, 68, 68, 0.05), rgba(239, 68, 68, 0.02));
        }

        .alert-pulse {
            position: absolute;
            top: 15px;
            right: 15px;
            width: 12px;
            height: 12px;
            background: var(--color-danger);
            border-radius: 50%;
            animation: pulse 2s ease-in-out infinite;
        }

        @keyframes pulse {
            0%, 100% {
                opacity: 1;
                transform: scale(1);
            }
            50% {
                opacity: 0.5;
                transform: scale(1.2);
            }
        }

        /* ============================================
           ANALYSIS CARDS GRID
           ============================================ */
        .analysis-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 24px;
            margin-bottom: 40px;
        }

        .analysis-card {
            background: var(--bg-primary);
            border: 1px solid var(--border-color);
            border-radius: 12px;
            padding: 24px;
            transition: var(--transition);
            animation: slideIn 0.6s ease-out forwards;
            opacity: 0;
            transform: translateY(20px);
        }

        .analysis-card:hover {
            box-shadow: var(--shadow-lg);
            transform: translateY(-5px);
            border-color: var(--color-primary);
        }

        .analysis-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .analysis-header h4 {
            font-size: 1.1rem;
            font-weight: 600;
            color: var(--text-primary);
            margin: 0;
        }

        .time-period {
            font-size: 0.85rem;
            color: var(--text-muted);
            background: var(--bg-secondary);
            padding: 4px 12px;
            border-radius: 6px;
        }

        .growth-visual {
            margin: 20px 0;
        }

        .growth-chart {
            display: flex;
            align-items: flex-end;
            justify-content: space-around;
            height: 100px;
            gap: 12px;
        }

        .bar {
            flex: 1;
            background: linear-gradient(180deg, var(--color-primary), var(--color-info));
            border-radius: 6px 6px 0 0;
            animation: growBar 1s cubic-bezier(0.4, 0, 0.2, 1);
            min-height: 20px;
        }

        @keyframes growBar {
            from {
                height: 0 !important;
            }
        }

        .conversion-visual {
            display: flex;
            justify-content: center;
            margin: 20px 0;
        }

        .circular-progress {
            position: relative;
            width: 140px;
            height: 140px;
        }

        .circular-progress svg {
            width: 100%;
            height: 100%;
            transform: rotate(-90deg);
        }

        .bg-circle {
            fill: none;
            stroke: var(--bg-secondary);
            stroke-width: 8;
        }

        .progress-circle {
            fill: none;
            stroke: url(#gradient);
            stroke-width: 8;
            stroke-dasharray: 314;
            stroke-dashoffset: calc(314 - (314 * var(--percent)) / 100);
            animation: fillCircle 2s cubic-bezier(0.4, 0, 0.2, 1);
            stroke-linecap: round;
        }

        @keyframes fillCircle {
            from {
                stroke-dashoffset: 314;
            }
        }

        .percent-text {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--text-primary);
        }

        .aov-visual {
            text-align: center;
            margin: 20px 0;
        }

        .aov-value {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--color-primary);
            margin-bottom: 15px;
        }

        .aov-bars {
            display: flex;
            gap: 8px;
            margin-bottom: 15px;
        }

        .mini-bar {
            height: 30px;
            background: linear-gradient(180deg, var(--color-success), var(--color-info));
            border-radius: 4px;
            animation: growBar 1.2s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .turnover-visual {
            margin: 20px 0;
        }

        .turnover-gauge {
            height: 8px;
            background: var(--bg-secondary);
            border-radius: 4px;
            overflow: hidden;
            margin-bottom: 15px;
        }

        .gauge-fill {
            height: 100%;
            background: linear-gradient(90deg, var(--color-success), var(--color-info));
            animation: growWidth 1.5s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .turnover-text {
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .turnover-value {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--text-primary);
        }

        .turnover-label {
            font-size: 0.85rem;
            color: var(--text-muted);
        }

        .analysis-footer {
            padding-top: 16px;
            border-top: 1px solid var(--border-color);
        }

        .analysis-footer p {
            margin: 0 0 8px 0;
            font-size: 0.9rem;
            color: var(--text-secondary);
        }

        .growth-percent, .success-text, .neutral-text {
            font-weight: 600;
            font-size: 0.85rem;
        }

        .growth-percent.success, .success-text {
            color: var(--color-success);
        }

        .neutral-text {
            color: var(--text-muted);
        }

        /* ============================================
           CHARTS SECTION
           ============================================ */
        .charts-section {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(400px, 1fr));
            gap: 24px;
            margin-bottom: 40px;
        }

        .chart-card {
            background: var(--bg-primary);
            border: 1px solid var(--border-color);
            border-radius: 12px;
            padding: 28px;
            transition: var(--transition);
            animation: slideIn 0.6s ease-out forwards;
            opacity: 0;
            transform: translateY(20px);
        }

        .chart-card:hover {
            box-shadow: var(--shadow-lg);
            border-color: var(--color-primary);
        }

        .chart-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 24px;
            gap: 20px;
        }

        .header-info h3 {
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--text-primary);
            margin: 0 0 6px 0;
        }

        .chart-subtitle {
            font-size: 0.9rem;
            color: var(--text-muted);
            margin: 0;
        }

        .chart-actions {
            display: flex;
            gap: 8px;
        }

        .chart-btn {
            padding: 6px 16px;
            border: 1px solid var(--border-color);
            background: var(--bg-secondary);
            color: var(--text-secondary);
            border-radius: 6px;
            cursor: pointer;
            font-size: 0.85rem;
            font-weight: 500;
            transition: var(--transition);
        }

        .chart-btn:hover {
            border-color: var(--color-primary);
            color: var(--color-primary);
        }

        .chart-btn.active {
            background: var(--color-primary);
            color: white;
            border-color: var(--color-primary);
        }

        .chart-container {
            position: relative;
            height: 350px;
            margin-bottom: 20px;
        }

        /* ============================================
           RECENT SALES SECTION
           ============================================ */
        .recent-section {
            background: var(--bg-primary);
            border: 1px solid var(--border-color);
            border-radius: 12px;
            padding: 28px;
            animation: slideIn 0.6s ease-out forwards;
            opacity: 0;
            transform: translateY(20px);
        }

        .recent-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
            padding-bottom: 16px;
            border-bottom: 2px solid var(--border-color);
        }

        .recent-header h3 {
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--text-primary);
            margin: 0;
        }

        .view-all-link {
            color: var(--color-primary);
            text-decoration: none;
            font-weight: 600;
            font-size: 0.95rem;
            transition: var(--transition);
        }

        .view-all-link:hover {
            color: var(--color-info);
        }

        .table-responsive {
            overflow-x: auto;
        }

        .recent-table {
            width: 100%;
            border-collapse: collapse;
        }

        .recent-table thead {
            background: var(--bg-secondary);
        }

        .recent-table th {
            padding: 16px 12px;
            text-align: left;
            font-weight: 600;
            color: var(--text-primary);
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 2px solid var(--border-color);
        }

        .recent-table td {
            padding: 16px 12px;
            border-bottom: 1px solid var(--border-color);
            color: var(--text-secondary);
            font-size: 0.95rem;
        }

        .recent-row {
            transition: var(--transition);
            animation: slideIn 0.6s ease-out forwards;
            opacity: 0;
            transform: translateX(-10px);
        }

        .recent-row:hover {
            background: var(--bg-secondary);
        }

        .invoice-badge, .items-badge, .status-badge {
            display: inline-block;
            padding: 6px 14px;
            border-radius: 6px;
            font-size: 0.85rem;
            font-weight: 600;
            white-space: nowrap;
        }

        .invoice-badge {
            background: rgba(59, 130, 246, 0.15);
            color: var(--color-primary);
        }

        .items-badge {
            background: rgba(107, 114, 128, 0.1);
            color: var(--text-secondary);
        }

        .status-badge.completed {
            background: rgba(16, 185, 129, 0.15);
            color: var(--color-success);
        }

        .amount-value {
            font-weight: 700;
            color: var(--text-primary);
        }

        .customer-name {
            font-weight: 500;
            color: var(--text-primary);
        }

        /* ============================================
           FOOTER
           ============================================ */
        .dashboard-footer {
            text-align: center;
            padding: 30px 20px;
            color: var(--text-muted);
            font-size: 0.9rem;
            border-top: 1px solid var(--border-color);
            margin-top: 50px;
        }

        .update-time {
            font-weight: 600;
            color: var(--color-primary);
        }

        /* ============================================
           RESPONSIVE DESIGN
           ============================================ */
        @media (max-width: 1200px) {
            .kpi-grid, .analysis-grid {
                grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
                gap: 20px;
            }

            .charts-section {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 768px) {
            .dashboard-container {
                padding: 20px 15px;
            }

            .dashboard-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
                margin-bottom: 30px;
            }

            .header-content h1 {
                font-size: 1.8rem;
            }

            .header-actions {
                width: 100%;
                justify-content: space-between;
            }

            .kpi-grid, .analysis-grid {
                grid-template-columns: 1fr;
                gap: 15px;
            }

            .chart-card {
                padding: 20px;
            }

            .chart-container {
                height: 300px;
            }

            .chart-header {
                flex-direction: column;
                gap: 15px;
            }

            .chart-actions {
                width: 100%;
                justify-content: flex-start;
            }

            .recent-table th, .recent-table td {
                padding: 12px 8px;
                font-size: 0.85rem;
            }
        }

        @media (max-width: 480px) {
            .dashboard-container {
                padding: 15px 10px;
            }

            .dashboard-header {
                margin-bottom: 20px;
            }

            .header-content h1 {
                font-size: 1.5rem;
            }

            .kpi-card {
                padding: 16px;
            }

            .card-icon-wrapper {
                width: 50px;
                height: 50px;
                font-size: 24px;
            }

            .card-value {
                font-size: 1.5rem;
            }

            .card-header {
                gap: 12px;
            }

            .chart-container {
                height: 200px;
            }

            .recent-table th, .recent-table td {
                padding: 10px 6px;
                font-size: 0.75rem;
            }

            .invoice-badge, .items-badge, .status-badge {
                padding: 4px 8px;
                font-size: 0.7rem;
            }
        }

        /* ============================================
           PRINT STYLES
           ============================================ */
        @media print {
            .dashboard-header,
            .dark-mode-toggle,
            .view-all-link,
            .chart-actions {
                display: none;
            }

            .kpi-card, .analysis-card, .chart-card, .recent-section {
                box-shadow: none;
                border: 1px solid #ccc;
                page-break-inside: avoid;
            }

            .recent-table {
                width: 100%;
            }
        }
    </style>

    <!-- JavaScript Functions -->
    <script>
        // Dark Mode Toggle
        function toggleDarkMode() {
            document.body.classList.toggle('dark-mode');
            localStorage.setItem('darkMode', document.body.classList.contains('dark-mode'));
        }

        // Load dark mode preference
        window.addEventListener('DOMContentLoaded', function () {
            if (localStorage.getItem('darkMode') === 'true') {
                document.body.classList.add('dark-mode');
            }
        });

        // Chart period change
        function changeChartPeriod(period) {
            console.log('Chart period changed to:', period);
            // Implement chart update logic
        }

        // Chart type change
        function changeChartType(type) {
            console.log('Chart type changed to:', type);
            // Implement chart type change logic
        }

        // Animate numbers on page load
        function animateNumbers() {
            const numberElements = document.querySelectorAll('.value-amount, .value-count');
            numberElements.forEach(el => {
                const finalValue = el.textContent;
                el.style.animation = 'fadeIn 0.5s ease-in';
            });
        }

        window.addEventListener('load', animateNumbers);
    </script>
    <style>
        /* ============================================
   DASHBOARD STYLESHEET - MODERN DESIGN
   With Animations, Gradients & Responsive Layout
   ============================================ */

/* ============================================
   CUSTOM PROPERTIES & COLOR VARIABLES
   ============================================ */
:root {
    /* Primary Colors */
    --color-primary: #3b82f6;
    --color-primary-light: #dbeafe;
    --color-primary-dark: #1e40af;
    
    /* Status Colors */
    --color-success: #10b981;
    --color-warning: #f59e0b;
    --color-danger: #ef4444;
    --color-info: #06b6d4;
    
    /* Neutral Colors */
    --color-dark: #1f2937;
    --color-light: #f9fafb;
    --color-gray: #6b7280;
    
    /* Background & Surface */
    --bg-primary: #ffffff;
    --bg-secondary: #f3f4f6;
    --bg-tertiary: #e5e7eb;
    
    /* Text Colors */
    --text-primary: #111827;
    --text-secondary: #6b7280;
    --text-muted: #9ca3af;
    
    /* Borders */
    --border-color: #e5e7eb;
    --border-radius: 12px;
    
    /* Shadows */
    --shadow-sm: 0 1px 2px 0 rgba(0, 0, 0, 0.05);
    --shadow-md: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
    --shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
    --shadow-xl: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
    
    /* Transitions */
    --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
    --transition-fast: all 0.2s cubic-bezier(0.4, 0, 0.2, 1);
    --transition-slow: all 0.5s cubic-bezier(0.4, 0, 0.2, 1);
    
    /* Spacing */
    --spacing-xs: 4px;
    --spacing-sm: 8px;
    --spacing-md: 16px;
    --spacing-lg: 24px;
    --spacing-xl: 32px;
    --spacing-2xl: 48px;
}

/* Dark Mode Variables */
body.dark-mode {
    --color-primary: #60a5fa;
    --bg-primary: #1f2937;
    --bg-secondary: #111827;
    --bg-tertiary: #374151;
    --text-primary: #f3f4f6;
    --text-secondary: #d1d5db;
    --border-color: #374151;
    --shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.5), 0 4px 6px -2px rgba(0, 0, 0, 0.4);
}

/* ============================================
   GLOBAL & RESET STYLES
   ============================================ */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
    background: var(--bg-primary);
    color: var(--text-primary);
    line-height: 1.6;
    transition: var(--transition);
}

/* ============================================
   CONTAINER & LAYOUT
   ============================================ */
.dashboard-container {
    max-width: 1600px;
    margin: 0 auto;
    padding: var(--spacing-xl) var(--spacing-lg);
    background: var(--bg-primary);
    min-height: 100vh;
}

/* ============================================
   HEADER STYLES
   ============================================ */
.dashboard-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: var(--spacing-2xl);
    padding-bottom: var(--spacing-lg);
    border-bottom: 2px solid var(--border-color);
    animation: slideDown 0.6s ease-out;
}

.header-content h1 {
    font-size: clamp(1.5rem, 5vw, 2.5rem);
    font-weight: 700;
    color: var(--text-primary);
    margin: 0;
    letter-spacing: -0.5px;
}

.header-subtitle {
    color: var(--text-secondary);
    font-size: 0.95rem;
    margin: 5px 0 0 0;
    font-weight: 500;
}

.header-actions {
    display: flex;
    align-items: center;
    gap: var(--spacing-md);
}

.last-updated {
    font-size: 0.85rem;
    color: var(--text-muted);
    display: flex;
    align-items: center;
    gap: var(--spacing-sm);
    padding: 8px 16px;
    background: var(--bg-secondary);
    border-radius: 6px;
    transition: var(--transition);
}

.last-updated:hover {
    background: var(--bg-tertiary);
}

.dark-mode-toggle {
    background: var(--bg-secondary);
    border: 1px solid var(--border-color);
    border-radius: 8px;
    padding: 10px 15px;
    cursor: pointer;
    font-size: 1.2rem;
    transition: var(--transition);
    display: flex;
    align-items: center;
    justify-content: center;
    user-select: none;
}

.dark-mode-toggle:hover {
    background: var(--color-primary);
    color: white;
    border-color: var(--color-primary);
    transform: scale(1.05);
}

.dark-mode-toggle:active {
    transform: scale(0.95);
}

/* ============================================
   KPI GRID & CARDS
   ============================================ */
.kpi-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: var(--spacing-lg);
    margin-bottom: var(--spacing-2xl);
}

.kpi-card {
    background: var(--bg-primary);
    border: 1px solid var(--border-color);
    border-radius: var(--border-radius);
    padding: var(--spacing-lg);
    transition: var(--transition);
    animation: slideIn 0.6s ease-out forwards;
    opacity: 0;
    transform: translateY(20px);
    cursor: pointer;
    position: relative;
    overflow: hidden;
}

@keyframes slideDown {
    from {
        opacity: 0;
        transform: translateY(-20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes slideIn {
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.kpi-card::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    height: 4px;
    background: linear-gradient(90deg, var(--color-primary), var(--color-info));
    transform: scaleX(0);
    transform-origin: left;
    transition: transform 0.4s cubic-bezier(0.4, 0, 0.2, 1);
}

.kpi-card:hover::before {
    transform: scaleX(1);
}

.kpi-card:hover {
    box-shadow: var(--shadow-lg);
    transform: translateY(-6px);
    border-color: var(--color-primary);
}

.kpi-card:hover .card-icon-wrapper {
    animation: bounce 0.6s cubic-bezier(0.68, -0.55, 0.265, 1.55);
}

@keyframes bounce {
    0%, 100% {
        transform: translateY(0);
    }
    50% {
        transform: translateY(-8px);
    }
}

.card-header {
    display: flex;
    align-items: center;
    gap: var(--spacing-md);
    margin-bottom: var(--spacing-md);
}

.card-icon-wrapper {
    width: 60px;
    height: 60px;
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 28px;
    font-weight: bold;
    position: relative;
    transition: var(--transition);
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.card-icon-wrapper.primary {
    background: linear-gradient(135deg, rgba(59, 130, 246, 0.2), rgba(59, 130, 246, 0.1));
    color: var(--color-primary);
    border: 1px solid rgba(59, 130, 246, 0.3);
}

.card-icon-wrapper.success {
    background: linear-gradient(135deg, rgba(16, 185, 129, 0.2), rgba(16, 185, 129, 0.1));
    color: var(--color-success);
    border: 1px solid rgba(16, 185, 129, 0.3);
}

.card-icon-wrapper.warning {
    background: linear-gradient(135deg, rgba(245, 158, 11, 0.2), rgba(245, 158, 11, 0.1));
    color: var(--color-warning);
    border: 1px solid rgba(245, 158, 11, 0.3);
}

.card-icon-wrapper.danger {
    background: linear-gradient(135deg, rgba(239, 68, 68, 0.2), rgba(239, 68, 68, 0.1));
    color: var(--color-danger);
    border: 1px solid rgba(239, 68, 68, 0.3);
}

.card-icon-wrapper.info {
    background: linear-gradient(135deg, rgba(6, 182, 212, 0.2), rgba(6, 182, 212, 0.1));
    color: var(--color-info);
    border: 1px solid rgba(6, 182, 212, 0.3);
}

.card-meta {
    display: flex;
    flex-direction: column;
    gap: 4px;
    flex: 1;
}

.card-label {
    font-weight: 600;
    color: var(--text-primary);
    font-size: 0.95rem;
}

.card-period {
    font-size: 0.85rem;
    color: var(--text-muted);
}

.card-body {
    margin-bottom: var(--spacing-md);
}

.card-value {
    font-size: 2rem;
    font-weight: 700;
    color: var(--text-primary);
    margin-bottom: var(--spacing-md);
    letter-spacing: -1px;
    animation: fadeIn 0.8s ease-out;
}

@keyframes fadeIn {
    from {
        opacity: 0;
    }
    to {
        opacity: 1;
    }
}

.value-amount, .value-count {
    background: linear-gradient(135deg, var(--color-primary), var(--color-info));
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
}

.card-analysis {
    display: flex;
    align-items: center;
    gap: var(--spacing-md);
    flex-wrap: wrap;
}

.trend-badge {
    display: inline-block;
    padding: 6px 12px;
    border-radius: 6px;
    font-size: 0.85rem;
    font-weight: 600;
    white-space: nowrap;
    animation: scaleIn 0.5s cubic-bezier(0.4, 0, 0.2, 1);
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

.trend-badge.success {
    background: rgba(16, 185, 129, 0.15);
    color: var(--color-success);
}

.trend-badge.danger {
    background: rgba(239, 68, 68, 0.15);
    color: var(--color-danger);
}

.trend-badge.neutral {
    background: rgba(107, 114, 128, 0.15);
    color: var(--text-secondary);
}

.trend-text {
    font-size: 0.85rem;
    color: var(--text-muted);
}

.progress-bar {
    height: 8px;
    background: var(--bg-secondary);
    border-radius: 4px;
    overflow: hidden;
    margin-top: var(--spacing-md);
    box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.1);
}

.progress-fill {
    height: 100%;
    background: linear-gradient(90deg, var(--color-primary), var(--color-info));
    border-radius: 4px;
    animation: growWidth 1.5s cubic-bezier(0.4, 0, 0.2, 1);
    box-shadow: 0 0 10px rgba(59, 130, 246, 0.5);
}

@keyframes growWidth {
    from {
        width: 0 !important;
    }
}

.alert-card {
    border-color: rgba(239, 68, 68, 0.3) !important;
    background: linear-gradient(135deg, rgba(239, 68, 68, 0.05), rgba(239, 68, 68, 0.02));
}

.alert-pulse {
    position: absolute;
    top: 15px;
    right: 15px;
    width: 12px;
    height: 12px;
    background: var(--color-danger);
    border-radius: 50%;
    animation: pulse 2s ease-in-out infinite;
    box-shadow: 0 0 8px rgba(239, 68, 68, 0.6);
}

@keyframes pulse {
    0%, 100% {
        opacity: 1;
        transform: scale(1);
    }
    50% {
        opacity: 0.6;
        transform: scale(1.2);
    }
}

/* ============================================
   ANALYSIS CARDS GRID
   ============================================ */
.analysis-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: var(--spacing-lg);
    margin-bottom: var(--spacing-2xl);
}

.analysis-card {
    background: var(--bg-primary);
    border: 1px solid var(--border-color);
    border-radius: var(--border-radius);
    padding: var(--spacing-lg);
    transition: var(--transition);
    animation: slideIn 0.6s ease-out forwards;
    opacity: 0;
    transform: translateY(20px);
}

.analysis-card:hover {
    box-shadow: var(--shadow-lg);
    transform: translateY(-6px);
    border-color: var(--color-primary);
}

.analysis-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: var(--spacing-md);
}

.analysis-header h4 {
    font-size: 1.1rem;
    font-weight: 600;
    color: var(--text-primary);
    margin: 0;
}

.time-period {
    font-size: 0.85rem;
    color: var(--text-muted);
    background: var(--bg-secondary);
    padding: 4px 12px;
    border-radius: 6px;
    white-space: nowrap;
}

/* Growth Chart */
.growth-visual {
    margin: var(--spacing-md) 0;
}

.growth-chart {
    display: flex;
    align-items: flex-end;
    justify-content: space-around;
    height: 100px;
    gap: var(--spacing-md);
}

.bar {
    flex: 1;
    background: linear-gradient(180deg, var(--color-primary), var(--color-info));
    border-radius: 6px 6px 0 0;
    animation: growBar 1s cubic-bezier(0.4, 0, 0.2, 1);
    min-height: 20px;
    position: relative;
    overflow: hidden;
}

.bar::after {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: linear-gradient(180deg, rgba(255, 255, 255, 0.1), transparent);
}

@keyframes growBar {
    from {
        height: 0 !important;
    }
}

/* Conversion Circular Progress */
.conversion-visual {
    display: flex;
    justify-content: center;
    margin: var(--spacing-md) 0;
}

.circular-progress {
    position: relative;
    width: 140px;
    height: 140px;
}

.circular-progress svg {
    width: 100%;
    height: 100%;
    transform: rotate(-90deg);
}

.bg-circle {
    fill: none;
    stroke: var(--bg-secondary);
    stroke-width: 8;
}

.progress-circle {
    fill: none;
    stroke: url(#gradient);
    stroke-width: 8;
    stroke-dasharray: 314;
    stroke-dashoffset: calc(314 - (314 * var(--percent)) / 100);
    animation: fillCircle 2s cubic-bezier(0.4, 0, 0.2, 1);
    stroke-linecap: round;
}

@keyframes fillCircle {
    from {
        stroke-dashoffset: 314;
    }
}

.percent-text {
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    font-size: 1.8rem;
    font-weight: 700;
    color: var(--text-primary);
    animation: scaleIn 0.6s ease-out;
}

/* Average Order Value */
.aov-visual {
    text-align: center;
    margin: var(--spacing-md) 0;
}

.aov-value {
    font-size: 2.5rem;
    font-weight: 700;
    color: var(--color-primary);
    margin-bottom: var(--spacing-md);
    animation: fadeIn 0.8s ease-out;
}

.aov-bars {
    display: flex;
    gap: var(--spacing-sm);
    margin-bottom: var(--spacing-md);
}

.mini-bar {
    flex: 1;
    height: 30px;
    background: linear-gradient(180deg, var(--color-success), var(--color-info));
    border-radius: 4px;
    animation: growBar 1.2s cubic-bezier(0.4, 0, 0.2, 1);
    position: relative;
    overflow: hidden;
}

/* Inventory Turnover */
.turnover-visual {
    margin: var(--spacing-md) 0;
}

.turnover-gauge {
    height: 8px;
    background: var(--bg-secondary);
    border-radius: 4px;
    overflow: hidden;
    margin-bottom: var(--spacing-md);
    box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.1);
}

.gauge-fill {
    height: 100%;
    background: linear-gradient(90deg, var(--color-success), var(--color-info));
    animation: growWidth 1.5s cubic-bezier(0.4, 0, 0.2, 1);
}

.turnover-text {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 4px;
}

.turnover-value {
    font-size: 1.8rem;
    font-weight: 700;
    color: var(--text-primary);
}

.turnover-label {
    font-size: 0.85rem;
    color: var(--text-muted);
}

.analysis-footer {
    padding-top: var(--spacing-md);
    border-top: 1px solid var(--border-color);
}

.analysis-footer p {
    margin: 0 0 8px 0;
    font-size: 0.9rem;
    color: var(--text-secondary);
}

.growth-percent, .success-text, .neutral-text {
    font-weight: 600;
    font-size: 0.85rem;
}

.growth-percent.success, .success-text {
    color: var(--color-success);
}

.neutral-text {
    color: var(--text-muted);
}

/* ============================================
   CHARTS SECTION
   ============================================ */
.charts-section {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(400px, 1fr));
    gap: var(--spacing-lg);
    margin-bottom: var(--spacing-2xl);
}

.chart-card {
    background: var(--bg-primary);
    border: 1px solid var(--border-color);
    border-radius: var(--border-radius);
    padding: var(--spacing-lg);
    transition: var(--transition);
    animation: slideIn 0.6s ease-out forwards;
    opacity: 0;
    transform: translateY(20px);
}

.chart-card:hover {
    box-shadow: var(--shadow-lg);
    border-color: var(--color-primary);
}

.chart-header {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    margin-bottom: var(--spacing-lg);
    gap: var(--spacing-md);
    flex-wrap: wrap;
}

.header-info h3 {
    font-size: 1.25rem;
    font-weight: 600;
    color: var(--text-primary);
    margin: 0 0 6px 0;
}

.chart-subtitle {
    font-size: 0.9rem;
    color: var(--text-muted);
    margin: 0;
}

.chart-actions {
    display: flex;
    gap: var(--spacing-sm);
}

.chart-btn {
    padding: 6px 16px;
    border: 1px solid var(--border-color);
    background: var(--bg-secondary);
    color: var(--text-secondary);
    border-radius: 6px;
    cursor: pointer;
    font-size: 0.85rem;
    font-weight: 500;
    transition: var(--transition);
    user-select: none;
}

.chart-btn:hover {
    border-color: var(--color-primary);
    color: var(--color-primary);
    background: var(--bg-primary);
}

.chart-btn.active {
    background: var(--color-primary);
    color: white;
    border-color: var(--color-primary);
    box-shadow: 0 4px 12px rgba(59, 130, 246, 0.4);
}

.chart-container {
    position: relative;
    height: 350px;
    margin-bottom: var(--spacing-md);
}

/* ============================================
   RECENT SALES SECTION
   ============================================ */
.recent-section {
    background: var(--bg-primary);
    border: 1px solid var(--border-color);
    border-radius: var(--border-radius);
    padding: var(--spacing-lg);
    animation: slideIn 0.6s ease-out forwards;
    opacity: 0;
    transform: translateY(20px);
}

.recent-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: var(--spacing-lg);
    padding-bottom: var(--spacing-md);
    border-bottom: 2px solid var(--border-color);
    flex-wrap: wrap;
    gap: var(--spacing-md);
}

.recent-header h3 {
    font-size: 1.25rem;
    font-weight: 600;
    color: var(--text-primary);
    margin: 0;
}

.view-all-link {
    color: var(--color-primary);
    text-decoration: none;
    font-weight: 600;
    font-size: 0.95rem;
    transition: var(--transition);
}

.view-all-link:hover {
    color: var(--color-info);
    transform: translateX(4px);
}

.table-responsive {
    overflow-x: auto;
    -webkit-overflow-scrolling: touch;
}

.recent-table {
    width: 100%;
    border-collapse: collapse;
}

.recent-table thead {
    background: var(--bg-secondary);
}

.recent-table th {
    padding: var(--spacing-md) var(--spacing-sm);
    text-align: left;
    font-weight: 600;
    color: var(--text-primary);
    font-size: 0.9rem;
    text-transform: uppercase;
    letter-spacing: 0.5px;
    border-bottom: 2px solid var(--border-color);
}

.recent-table td {
    padding: var(--spacing-md) var(--spacing-sm);
    border-bottom: 1px solid var(--border-color);
    color: var(--text-secondary);
    font-size: 0.95rem;
}

.recent-row {
    transition: var(--transition);
    animation: slideIn 0.6s ease-out forwards;
    opacity: 0;
    transform: translateX(-10px);
}

.recent-row:hover {
    background: var(--bg-secondary);
    transform: translateX(4px);
}

.invoice-badge, .items-badge, .status-badge {
    display: inline-block;
    padding: 6px 14px;
    border-radius: 6px;
    font-size: 0.85rem;
    font-weight: 600;
    white-space: nowrap;
    transition: var(--transition);
}

.invoice-badge {
    background: rgba(59, 130, 246, 0.15);
    color: var(--color-primary);
}

.items-badge {
    background: rgba(107, 114, 128, 0.1);
    color: var(--text-secondary);
}

.status-badge.completed {
    background: rgba(16, 185, 129, 0.15);
    color: var(--color-success);
}

.amount-value {
    font-weight: 700;
    color: var(--text-primary);
}

.customer-name {
    font-weight: 500;
    color: var(--text-primary);
}

/* ============================================
   FOOTER
   ============================================ */
.dashboard-footer {
    text-align: center;
    padding: var(--spacing-lg) var(--spacing-md);
    color: var(--text-muted);
    font-size: 0.9rem;
    border-top: 1px solid var(--border-color);
    margin-top: var(--spacing-2xl);
    animation: slideIn 0.6s ease-out 1s backwards;
}

.update-time {
    font-weight: 600;
    color: var(--color-primary);
}

/* ============================================
   RESPONSIVE DESIGN
   ============================================ */
@media (max-width: 1200px) {
    .kpi-grid, .analysis-grid {
        grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
        gap: var(--spacing-md);
    }

    .charts-section {
        grid-template-columns: 1fr;
    }

    .dashboard-container {
        padding: var(--spacing-lg) var(--spacing-md);
    }
}

@media (max-width: 768px) {
    .dashboard-container {
        padding: var(--spacing-md) var(--spacing-sm);
    }

    .dashboard-header {
        flex-direction: column;
        align-items: flex-start;
        gap: var(--spacing-md);
        margin-bottom: var(--spacing-lg);
    }

    .header-content h1 {
        font-size: 1.8rem;
    }

    .header-actions {
        width: 100%;
        justify-content: space-between;
    }

    .kpi-grid, .analysis-grid {
        grid-template-columns: 1fr;
        gap: var(--spacing-md);
    }

    .chart-card {
        padding: var(--spacing-md);
    }

    .chart-container {
        height: 300px;
    }

    .chart-header {
        flex-direction: column;
        align-items: stretch;
        gap: var(--spacing-md);
    }

    .chart-actions {
        width: 100%;
    }

    .recent-table th, .recent-table td {
        padding: var(--spacing-sm) 8px;
        font-size: 0.85rem;
    }

    .recent-header {
        flex-direction: column;
        align-items: flex-start;
    }
}

@media (max-width: 480px) {
    .dashboard-container {
        padding: var(--spacing-md) var(--spacing-xs);
    }

    .dashboard-header {
        margin-bottom: var(--spacing-lg);
        padding-bottom: var(--spacing-md);
    }

    .header-content h1 {
        font-size: 1.5rem;
    }

    .header-subtitle {
        font-size: 0.8rem;
    }

    .kpi-card {
        padding: var(--spacing-md);
    }

    .card-icon-wrapper {
        width: 50px;
        height: 50px;
        font-size: 24px;
    }

    .card-value {
        font-size: 1.5rem;
    }

    .card-header {
        gap: var(--spacing-sm);
    }

    .card-label {
        font-size: 0.9rem;
    }

    .chart-container {
        height: 200px;
    }

    .recent-table th, .recent-table td {
        padding: var(--spacing-sm) 6px;
        font-size: 0.75rem;
    }

    .invoice-badge, .items-badge, .status-badge {
        padding: 4px 8px;
        font-size: 0.7rem;
    }

    .progress-bar {
        height: 6px;
    }

    .analysis-card {
        padding: var(--spacing-md);
    }
}

/* ============================================
   PRINT STYLES
   ============================================ */
@media print {
    .dashboard-header,
    .dark-mode-toggle,
    .view-all-link,
    .chart-actions,
    .last-updated {
        display: none;
    }

    .kpi-card, .analysis-card, .chart-card, .recent-section {
        box-shadow: none;
        border: 1px solid #ccc;
        page-break-inside: avoid;
        background: white;
        color: black;
    }

    .recent-table {
        width: 100%;
    }

    .kpi-card:hover {
        transform: none;
        box-shadow: none;
    }
}

/* ============================================
   ACCESSIBILITY
   ============================================ */
@media (prefers-reduced-motion: reduce) {
    * {
        animation-duration: 0.01ms !important;
        animation-iteration-count: 1 !important;
        transition-duration: 0.01ms !important;
    }
}

@media (prefers-color-scheme: dark) {
    body {
        color-scheme: dark;
    }
}

    </style>
</asp:Content>
