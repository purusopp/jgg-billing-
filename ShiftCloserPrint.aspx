<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ShiftCloserPrint.aspx.cs" Inherits="TaskManagement.ShiftCloserPrint" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Shift Closer - Invoice Report</title>
    <link rel="stylesheet" href="Styles/ShiftCloserPrint.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="print-toolbar no-print">
            <button type="button" class="btn-print" onclick="window.print()"><i class="fas fa-print"></i> Print Report</button>
            <button type="button" class="btn-pdf" onclick="DownloadPDF()"><i class="fas fa-file-pdf"></i> Download PDF</button>
            <button type="button" class="btn-back" onclick="window.history.back()"><i class="fas fa-arrow-left"></i> Back</button>
        </div>

        <!-- Invoice Container -->
        <div class="invoice-container">
            <!-- Invoice Header -->
            <div class="invoice-header">
                <div class="company-section">
                    <div class="company-logo">
                        <i class="fas fa-store-alt"></i>
                    </div>
                    <div class="company-info">
                        <h1 class="company-name">JGG VENTURES</h1>
                        <p class="company-subtitle">Daily Shift Closure Report</p>
                        <p class="company-address">123 Business Street, City - 123456</p>
                        <p class="company-contact">Phone: +91-XXXXXXXXXX | Email: info@jggventures.com</p>
                    </div>
                </div>

                <div class="invoice-info">
                    <h2>SHIFT REPORT</h2>
                    <div class="info-row">
                        <span class="label">Shift Date:</span>
                        <span class="value"><asp:Label ID="lblReportDate" runat="server"></asp:Label></span>
                    </div>
                    <div class="info-row">
                        <span class="label">Start Time:</span>
                        <span class="value"><asp:Label ID="lblReportStartTime" runat="server"></asp:Label></span>
                    </div>
                    <div class="info-row">
                        <span class="label">Report Generated:</span>
                        <span class="value"><asp:Label ID="lblReportTime" runat="server"></asp:Label></span>
                    </div>
                </div>
            </div>

            <!-- Sales Section -->
            <div class="report-section">
                <h3 class="section-title"><i class="fas fa-shopping-cart"></i> Sales Summary</h3>
                <table class="report-table">
                    <thead>
                        <tr>
                            <th>S.No</th>
                            <th>Item Name</th>
                            <th>Quantity</th>
                            <th>Price (₹)</th>
                            <th>Total (₹)</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptSalesItems" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td><%# Container.ItemIndex + 1 %></td>
                                    <td><%# Eval("ItemName") %></td>
                                    <td style="text-align: right;"><%# string.Format("{0:F2}", Eval("Quantity")) %></td>
                                    <td style="text-align: right;"><%# string.Format("{0:F2}", Eval("Price")) %></td>
                                    <td style="text-align: right;"><%# string.Format("{0:F2}", Eval("TotalAmount")) %></td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>

            <!-- Expenses Section -->
            <div class="report-section">
                <h3 class="section-title"><i class="fas fa-receipt"></i> Expenses Summary</h3>
                <table class="report-table">
                    <thead>
                        <tr>
                            <th>S.No</th>
                            <th>Item Name</th>
                            <th>Quantity</th>
                            <th>Price (₹)</th>
                            <th>Total (₹)</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptExpenses" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td><%# Container.ItemIndex + 1 %></td>
                                    <td><%# Eval("ItemName") %></td>
                                    <td style="text-align: right;"><%# string.Format("{0:F2}", Eval("Quantity")) %></td>
                                    <td style="text-align: right;"><%# string.Format("{0:F2}", Eval("UnitPrice")) %></td>
                                    <td style="text-align: right;"><%# string.Format("{0:F2}", Eval("TotalAmount")) %></td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>

            <!-- Payment Summary -->
            <div class="payment-summary">
                <h3 class="section-title"><i class="fas fa-money-bill-alt"></i> Payment Mode Summary</h3>
                <div class="summary-grid">
                    <div class="summary-item">
                        <span class="label">Cash Sales:</span>
                        <span class="amount">₹ <asp:Label ID="lblCashAmount" runat="server">0.00</asp:Label></span>
                    </div>
                    <div class="summary-item">
                        <span class="label">UPI Sales:</span>
                        <span class="amount">₹ <asp:Label ID="lblUPIAmount" runat="server">0.00</asp:Label></span>
                    </div>
                    <div class="summary-item">
                        <span class="label">Card Sales:</span>
                        <span class="amount">₹ <asp:Label ID="lblCardAmount" runat="server">0.00</asp:Label></span>
                    </div>
                    <div class="summary-item">
                        <span class="label">Total Sales:</span>
                        <span class="amount highlight">₹ <asp:Label ID="lblTotalSalesAmount" runat="server">0.00</asp:Label></span>
                    </div>
                    <div class="summary-item">
                        <span class="label">Total Expenses:</span>
                        <span class="amount">₹ <asp:Label ID="lblTotalExpenseAmount" runat="server">0.00</asp:Label></span>
                    </div>
                    <div class="summary-item">
                        <span class="label">Net Amount:</span>
                        <span class="amount net">₹ <asp:Label ID="lblNetAmount" runat="server">0.00</asp:Label></span>
                    </div>
                </div>
            </div>

            <!-- Footer -->
            <div class="invoice-footer">
                <p class="footer-text">Thank you for using JGG VENTURES</p>
                <p class="footer-note">This is a computer-generated document. No signature required.</p>
            </div>
        </div>
    </form>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>
    <script>
        function DownloadPDF() {
            var element = document.querySelector('.invoice-container');
            var shiftDate = document.getElementById('<%= lblReportDate.ClientID %>').innerText;
            var opt = {
                margin: [5, 5, 5, 5],
                filename: 'Shift_Report_' + shiftDate.replace(/\//g, '-') + '.pdf',
                image: { type: 'jpeg', quality: 0.98 },
                html2canvas: { scale: 2, useCORS: true },
                jsPDF: { unit: 'mm', format: 'a4', orientation: 'portrait' }
            };
            html2pdf().set(opt).from(element).save();
        }
    </script>
</body>
</html>
