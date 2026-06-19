<%@ Page Title="Shift Closer List" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ShiftCloserList.aspx.cs" Inherits="ShiftCloserList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        /* ── Card ── */
        .shift-card {
            border-left: 4px solid #6f42c1;
            transition: transform 0.3s;
            margin-bottom: 15px;
        }
        .shift-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(111, 66, 193, 0.2);
        }

        /* ── Payment badges ── */
        .payment-badge {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
            margin-right: 5px;
        }
        .badge-cash { background-color: #d4edda; color: #155724; }
        .badge-upi  { background-color: #cfe2ff; color: #084298; }
        .badge-card { background-color: #f8d7da; color: #842029; }

        /* ── Amount display ── */
        .amount-display { font-size: 18px; font-weight: bold; color: #6f42c1; }

        /* ── Header banner ── */
        .shift-header {
            background: linear-gradient(135deg, #6f42c1 0%, #b19cd9 100%);
            color: white;
            padding: 20px;
            border-radius: 8px 8px 0 0;
            margin-bottom: 15px;
        }

        /* ── Table hover ── */
        .table-striped tbody tr:hover { background-color: #f5e6ff; }

        /* ── Action buttons ── */
        .action-btn { padding: 6px 12px; font-size: 12px; margin-right: 5px; }

        /* ── Summary box ── */
        .summary-box {
            background: #f8f9fa;
            border-left: 4px solid #6f42c1;
            padding: 15px;
            margin-bottom: 15px;
            border-radius: 4px;
        }
        .summary-title { font-weight: bold; color: #6f42c1; margin-bottom: 10px; }
        .summary-amount { font-size: 20px; font-weight: bold; color: #28a745; }

        /* ── Section title bar ── */
        .section-title {
            background: #6f42c1;
            color: white;
            padding: 6px 12px;
            border-radius: 4px;
            font-size: 13px;
            margin: 12px 0 6px 0;
        }

        /* ── Total row ── */
        .total-row td { font-weight: bold; background-color: #f5e6ff; }

        /* ── Close shift button ── */
        .btn-close-shift {
            background: linear-gradient(135deg, #dc3545, #a71d2a);
            color: white;
            border: none;
            padding: 10px 24px;
            font-size: 15px;
            border-radius: 6px;
            font-weight: bold;
        }

        /* ── Shift time display ── */
        .shift-time-row {
            display: flex;
            align-items: center;
            gap: 18px;
            margin-top: 4px;
            margin-bottom: 2px;
            flex-wrap: wrap;
        }
        .shift-time-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: #f3eeff;
            border: 1px solid #c9b3f5;
            border-radius: 20px;
            padding: 4px 14px;
            font-size: 13px;
            color: #4b1fa8;
            font-weight: 600;
        }
        .shift-time-badge i {
            color: #6f42c1;
            font-size: 13px;
        }
        .shift-time-label {
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: #9b6de0;
            margin-right: 2px;
        }
        .shift-time-value {
            font-size: 14px;
            font-weight: 700;
            color: #3b1087;
        }
        .shift-time-divider {
            width: 1px;
            height: 14px;
            background: #c9b3f5;
            display: inline-block;
            margin: 0 4px;
        }
    </style>

    <div class="container-fluid mt-4">

        <!-- ── Header ─────────────────────────────────────────── -->
        <div class="shift-header">
            <div class="row">
                <div class="col-md-7">
                    <h2><i class="fas fa-receipt"></i> Shift Closer Reports</h2>
                    <p>All shift closing records – JGG VENTURES</p>
                </div>
                <div class="col-md-5 text-right">
                    <asp:Button ID="btnNextShiftSales" runat="server" CssClass="btn btn-warning btn-sm mr-2"
                        Text="▶ Next Shift Start Sales" OnClick="BtnNextShiftSales_Click" />
                    <asp:Button ID="btnCloseShift" runat="server" CssClass="btn-close-shift btn-sm mr-2"
                        Text="✕ Close Shift (Auto Logout)" OnClick="BtnCloseShift_Click"
                        OnClientClick="return confirm('Close current shift and logout?');" />
                    <asp:Button ID="btnExportExcel" runat="server" CssClass="btn btn-success btn-sm"
                        Text="Export Excel" OnClick="BtnExportExcel_Click" />
                </div>
            </div>
        </div>

        <!-- ── Filter ─────────────────────────────────────────── -->
        <div class="card mb-4">
            <div class="card-body">
                <div class="row">
                    <div class="col-md-3">
                        <label><strong>From Date</strong></label>
                        <asp:TextBox ID="txtFromDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="col-md-3">
                        <label><strong>To Date</strong></label>
                        <asp:TextBox ID="txtToDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="col-md-3">
                        <label><strong>Payment Mode</strong></label>
                        <asp:DropDownList ID="ddlPaymentFilter" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">All Payment Modes</asp:ListItem>
                            <asp:ListItem Value="CASH">Cash</asp:ListItem>
                            <asp:ListItem Value="UPI">UPI</asp:ListItem>
                            <asp:ListItem Value="CARD">Card</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-3" style="padding-top:32px;">
                        <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-primary btn-block"
                            Text="Search" OnClick="BtnSearch_Click" />
                    </div>
                </div>
            </div>
        </div>

        <!-- ── Summary Cards ──────────────────────────────────── -->
        <div class="row mb-4">
            <div class="col-md-3">
                <div class="summary-box">
                    <div class="summary-title"><i class="fas fa-money-bill"></i> Total Cash</div>
                    <div class="summary-amount">₹<asp:Label ID="lblTotalCash" runat="server">0.00</asp:Label></div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="summary-box">
                    <div class="summary-title"><i class="fas fa-mobile-alt"></i> Total UPI</div>
                    <div class="summary-amount">₹<asp:Label ID="lblTotalUPI" runat="server">0.00</asp:Label></div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="summary-box">
                    <div class="summary-title"><i class="fas fa-credit-card"></i> Total Card</div>
                    <div class="summary-amount">₹<asp:Label ID="lblTotalCard" runat="server">0.00</asp:Label></div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="summary-box">
                    <div class="summary-title"><i class="fas fa-chart-line"></i> Grand Total</div>
                    <div class="summary-amount">₹<asp:Label ID="lblGrandTotal" runat="server">0.00</asp:Label></div>
                </div>
            </div>
        </div>

        <!-- ── Shift Records Repeater ─────────────────────────── -->
        <asp:Repeater ID="rptShiftClosers" runat="server">
            <ItemTemplate>
                <div class="card shift-card">
                    <div class="card-body">

                        <!-- Shift Title Row -->
                        <div class="row">
                            <div class="col-md-6">
                                <h5>
                                    <i class="fas fa-clock"></i>
                                    Shift <strong><%# Eval("ShiftCloserNo") %></strong> –
                                    <%# Convert.ToDateTime(Eval("ShiftDate")).ToString("dd MMM yyyy") %>
                                </h5>

                                <!-- ── Styled Start / End time badges ── -->
                                <div class="shift-time-row">
                                    <div class="shift-time-badge">
                                        <i class="fas fa-hourglass-start"></i>
                                        <span class="shift-time-label">Start</span>
                                        <span class="shift-time-divider"></span>
                                        <span class="shift-time-value">
                                            <%# Eval("StartTime") != DBNull.Value
                                                ? DateTime.Today.Add((TimeSpan)Eval("StartTime")).ToString("hh:mm tt")
                                                : "—" %>
                                        </span>
                                    </div>
                                    <div class="shift-time-badge">
                                        <i class="fas fa-hourglass-end"></i>
                                        <span class="shift-time-label">End</span>
                                        <span class="shift-time-divider"></span>
                                        <span class="shift-time-value">
                                            <%# Eval("EndTime") != DBNull.Value
                                                ? DateTime.Today.Add((TimeSpan)Eval("EndTime")).ToString("hh:mm tt")
                                                : "—" %>
                                        </span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6 text-right">
                                <span class="badge-cash payment-badge">
                                    Cash: ₹<%# (Convert.ToDecimal(Eval("TotalSales"))
                                                - Convert.ToDecimal(Eval("UPISales"))
                                                - Convert.ToDecimal(Eval("CardSales"))).ToString("0.00") %>
                                </span>
                                <span class="badge-upi payment-badge">UPI: ₹<%# Convert.ToDecimal(Eval("UPISales")).ToString("0.00") %></span>
                                <span class="badge-card payment-badge">Card: ₹<%# Convert.ToDecimal(Eval("CardSales")).ToString("0.00") %></span>
                            </div>
                        </div>

                        <hr />

                        <!-- Items Sold Table -->
                        <div class="section-title"><i class="fas fa-boxes"></i> Items Sold</div>
                        <div class="table-responsive">
                            <table class="table table-sm table-striped table-bordered">
                                <thead class="thead-light">
                                    <tr>
                                        <th style="width:5%;">S.No</th>
                                        <th>Item Name</th>
                                        <th style="width:10%;">Qty</th>
                                        <th style="width:13%;">Price</th>
                                        <th style="width:16%;">Total Amount</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <%# RenderShiftItems(Eval("ShiftCloserId").ToString()) %>
                                </tbody>
                            </table>
                        </div>

                        <!-- Expense Table -->
                        <%-- FIX: pass ShiftCloserId so expenses are filtered per shift --%>
                        <div class="section-title"><i class="fas fa-file-invoice-dollar"></i> Expense List</div>
                        <div class="table-responsive">
                            <table class="table table-sm table-striped table-bordered">
                                <thead class="thead-light">
                                    <tr>
                                        <th style="width:5%;">S.No</th>
                                        <th>Item Name</th>
                                        <th style="width:10%;">Quantity</th>
                                        <th style="width:13%;">Price</th>
                                        <th style="width:16%;">Total Amount</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <%# RenderShiftExpenses(Eval("ShiftCloserId").ToString()) %>
                                </tbody>
                            </table>
                        </div>

                        <!-- Financial Summary -->
                        <div class="row mt-3">
                            <div class="col-md-6">
                                <div class="summary-box">
                                    <div><strong>Total Sales:</strong>
                                        <span class="float-right">₹<%# Convert.ToDecimal(Eval("TotalSales")).ToString("0.00") %></span>
                                    </div>
                                    <div><strong>Total Expenses:</strong>
                                        <span class="float-right">₹<%# Convert.ToDecimal(Eval("TotalExpenses")).ToString("0.00") %></span>
                                    </div>
                                    <div style="border-top:1px solid #ddd;padding-top:10px;margin-top:10px;">
                                        <strong>Net Amount:</strong>
                                        <span class="float-right summary-amount">₹<%# Convert.ToDecimal(Eval("NetAmount")).ToString("0.00") %></span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="summary-box">
                                    <div><strong>Opening Balance:</strong>
                                        <span class="float-right">₹<%# Convert.ToDecimal(Eval("OpeningBalance")).ToString("0.00") %></span>
                                    </div>
                                    <div><strong>Cash Collected:</strong>
                                        <span class="float-right">₹<%# Convert.ToDecimal(Eval("CashCollected")).ToString("0.00") %></span>
                                    </div>
                                    <div><strong>Cash Difference:</strong>
                                        <span class="float-right"
                                            style="color:<%# Convert.ToDecimal(Eval("CashDifference")) >= 0 ? "green" : "red" %>;">
                                            ₹<%# Convert.ToDecimal(Eval("CashDifference")).ToString("0.00") %>
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Action Buttons -->
                        <div class="mt-3">
                            <asp:Button ID="btnView" runat="server" CssClass="btn btn-sm btn-info action-btn"
                                Text="View Details" CommandArgument='<%# Eval("ShiftCloserId") %>'
                                OnCommand="BtnView_Command" />
                            <asp:Button ID="btnPrintPDF" runat="server" CssClass="btn btn-sm btn-warning action-btn"
                                Text="🖨 Print PDF" CommandArgument='<%# Eval("ShiftCloserId") %>'
                                OnCommand="BtnPrintPDF_Command" />
                            <asp:Button ID="btnDownload" runat="server" CssClass="btn btn-sm btn-success action-btn"
                                Text="⬇ Download PDF" CommandArgument='<%# Eval("ShiftCloserId") %>'
                                OnCommand="BtnDownload_Command" />
                            <asp:Button ID="btnEdit" runat="server" CssClass="btn btn-sm btn-primary action-btn"
                                Text="Edit" CommandArgument='<%# Eval("ShiftCloserId") %>'
                                OnCommand="BtnEdit_Command" />
                            <asp:Button ID="btnDelete" runat="server" CssClass="btn btn-sm btn-danger action-btn"
                                Text="Delete" CommandArgument='<%# Eval("ShiftCloserId") %>'
                                OnCommand="BtnDelete_Command"
                                OnClientClick="return confirm('Are you sure you want to delete this shift record?');" />
                        </div>

                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>

        <asp:Label ID="lblNoRecords" runat="server" CssClass="alert alert-info d-block"
            Text="No shift records found." Visible="false"></asp:Label>

    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function () {
            var today = new Date();
            var thirtyDaysAgo = new Date(today.getTime() - (30 * 24 * 60 * 60 * 1000));
            var fromField = document.getElementById('<%= txtFromDate.ClientID %>');
            var toField   = document.getElementById('<%= txtToDate.ClientID %>');
            if (fromField && !fromField.value) fromField.valueAsDate = thirtyDaysAgo;
            if (toField && !toField.value) toField.valueAsDate = today;
        });
    </script>
</asp:Content>
