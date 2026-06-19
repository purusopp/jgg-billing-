<%@ Page Title="Sales Reports" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SalesReport.aspx.cs" Inherits="TaskManagement.SalesReport" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <link rel="stylesheet" href="~/Styles/SalesReport.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />

    <div class="report-container">
        <div class="report-header">
            <h1><i class="fas fa-chart-bar"></i> Sales Reports</h1>
            <p> business analytics and reporting system</p>
        </div>

        <!-- Filter Section -->
        <div class="filter-section">
            <div class="filter-row">

                <div class="filter-group">
                    <label>Report Type *</label>
                    <asp:DropDownList ID="ddlReportType" runat="server" CssClass="form-control"
                        AutoPostBack="true" OnSelectedIndexChanged="ddlReportType_SelectedIndexChanged">
                        <asp:ListItem Value="">-- Select Report --</asp:ListItem>
                        <asp:ListItem Value="Sales">Sales Report</asp:ListItem>
                        <asp:ListItem Value="Purchase">Purchase Report</asp:ListItem>
                        <asp:ListItem Value="Stock">Stock Report</asp:ListItem>
                        <asp:ListItem Value="GST">GST Report</asp:ListItem>
                        <asp:ListItem Value="Expense">Expense Report</asp:ListItem>
                        <asp:ListItem Value="Income">Income Report</asp:ListItem>
                        <asp:ListItem Value="Opening">Opening Balance Report</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="filter-group" id="divCustomerFilter" runat="server">
                    <label>Customer Name</label>
                    <asp:TextBox ID="txtCustomerName" runat="server" CssClass="form-control"
                        placeholder="Search customer…"></asp:TextBox>
                </div>

                <div class="filter-group">
                    <label>From Date</label>
                    <asp:TextBox ID="txtFromDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                </div>

                <div class="filter-group">
                    <label>To Date</label>
                    <asp:TextBox ID="txtToDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                </div>

                <div class="filter-group filter-actions">
                    <asp:Button ID="btnGenerateReport" runat="server" Text="Generate Report"
                        CssClass="btn btn-primary" OnClick="btnGenerateReport_Click" />
                    <asp:Button ID="btnReset" runat="server" Text="Reset"
                        CssClass="btn btn-secondary" OnClick="btnReset_Click" />
                </div>

            </div>
        </div>

        <!-- Statistics Section -->
        <asp:Panel ID="pnlStatistics" runat="server" Visible="false">
            <div class="statistics-section">

                <div class="stat-card">
                    <div class="stat-icon total"><i class="fas fa-calculator"></i></div>
                    <div class="stat-content">
                        <h3>Total Amount</h3>
                        <p class="stat-value"><asp:Label ID="lblTotalAmount" runat="server">&#8377; 0.00</asp:Label></p>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon count"><i class="fas fa-list"></i></div>
                    <div class="stat-content">
                        <h3>Total Records</h3>
                        <p class="stat-value"><asp:Label ID="lblTotalRecords" runat="server">0</asp:Label></p>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon average"><i class="fas fa-chart-pie"></i></div>
                    <div class="stat-content">
                        <h3>Average Amount</h3>
                        <p class="stat-value"><asp:Label ID="lblAverageAmount" runat="server">&#8377; 0.00</asp:Label></p>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon tax"><i class="fas fa-percent"></i></div>
                    <div class="stat-content">
                        <h3>Total Tax / GST</h3>
                        <p class="stat-value"><asp:Label ID="lblTotalTax" runat="server">&#8377; 0.00</asp:Label></p>
                    </div>
                </div>

            </div>
        </asp:Panel>

        <!-- Actions Section -->
        <asp:Panel ID="pnlActions" runat="server" Visible="false" CssClass="actions-section">
            <asp:Button ID="btnPrint" runat="server" Text="🖨 Print Report" CssClass="btn btn-info"
                OnClientClick="PrintTableOnly(); return false;" />
            <asp:Button ID="btnExportExcel" runat="server" Text="📊 Export to Excel"
                CssClass="btn btn-success" OnClick="btnExportExcel_Click" />
        </asp:Panel>

        <!-- Report Data Section -->
        <asp:Panel ID="pnlReportData" runat="server" Visible="false" CssClass="report-data-section">

            <div class="report-title-bar">
                <h2><i class="fas fa-table"></i> <asp:Label ID="lblReportTitle" runat="server"></asp:Label></h2>
                <span class="record-count-badge">
                    <asp:Label ID="lblBadgeCount" runat="server"></asp:Label>
                </span>
            </div>

            <div class="table-responsive" id="printableTable">
                <asp:GridView ID="gvReportData" runat="server" CssClass="report-grid"
                    AutoGenerateColumns="False" CellPadding="0" CellSpacing="0"
                    BorderWidth="0" AllowPaging="True" PageSize="20"
                    OnPageIndexChanging="gvReportData_PageIndexChanging">
                    <Columns>
                        <%-- Columns are added programmatically in code-behind --%>
                    </Columns>
                    <HeaderStyle CssClass="grid-header" />
                    <RowStyle CssClass="grid-row" />
                    <AlternatingRowStyle CssClass="grid-row-alt" />
                    <PagerStyle CssClass="grid-pager" />
                    <EmptyDataTemplate>
                        <div class="empty-grid">
                            <i class="fas fa-inbox"></i>
                            <p>No records found for the selected criteria.</p>
                        </div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </div>
        </asp:Panel>

        <!-- No Data Message -->
        <asp:Label ID="lblNoData" runat="server" CssClass="no-data-message" Visible="false">
            <i class="fas fa-search"></i>&nbsp;
            No data available for the selected criteria. Please adjust your filters and try again.
        </asp:Label>

    </div><!-- /.report-container -->

    <!-- Hidden Print Header (shown only during print / PDF) -->
    <div id="printHeader" style="display:none;">
        <div class="print-company-name">JGG VENTURES MANAGEMENT SYSTEM</div>
        <div class="print-report-title" id="printReportTitle"></div>
        <div class="print-meta">
            <span id="printDateRange"></span>
            <span id="printGenerated"></span>
        </div>
        <hr class="print-divider" />
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>
    <script>
        /* =====================================================================
           PrintTableOnly – opens a new window showing ONLY the data table
           with a styled company / report header
           ===================================================================== */
        function PrintTableOnly() {
            var tableWrap = document.getElementById('printableTable');
            if (!tableWrap) { alert('No report data to print.'); return; }

            var reportTitle = document.getElementById('<%= lblReportTitle.ClientID %>');
            var titleText = reportTitle ? reportTitle.innerText : 'Report';
            var fromDate = document.getElementById('<%= txtFromDate.ClientID %>');
            var toDate = document.getElementById('<%= txtToDate.ClientID %>');
            var dateRange = (fromDate && toDate)
                ? 'Period: ' + fromDate.value + ' to ' + toDate.value
                : '';
            var generated = 'Generated: ' + new Date().toLocaleString('en-IN');

            var printWindow = window.open('', '_blank', 'width=1100,height=750');
            printWindow.document.write('<!DOCTYPE html><html><head><meta charset="utf-8">');
            printWindow.document.write('<title>' + titleText + '</title>');
            printWindow.document.write('<style>' + getPrintCSS() + '</style>');
            printWindow.document.write('</head><body>');

            // Header block
            printWindow.document.write(
                '<div class="ph-wrap">' +
                '<div class="ph-company">JGG VENTURES MANAGEMENT SYSTEM</div>' +
                '<div class="ph-title">' + titleText + '</div>' +
                '<div class="ph-meta">' +
                '<span>' + dateRange + '</span>' +
                '<span>' + generated + '</span>' +
                '</div>' +
                '<hr class="ph-hr">' +
                '</div>'
            );

            // Table clone
            printWindow.document.write('<div class="table-wrap">');
            printWindow.document.write(tableWrap.innerHTML);
            printWindow.document.write('</div>');

            printWindow.document.write('</body></html>');
            printWindow.document.close();

            // Trigger print after resources load
            printWindow.onload = function () {
                printWindow.focus();
                printWindow.print();
                printWindow.close();
            };
        }

        /* =====================================================================
           DownloadPDF – captures only the data table + a styled header block
           ===================================================================== */
        function DownloadPDF() {
            var tableWrap = document.getElementById('printableTable');
            if (!tableWrap) { alert('No report data to download.'); return; }

            var reportTitle = document.getElementById('<%= lblReportTitle.ClientID %>');
            var titleText = reportTitle ? reportTitle.innerText : 'Report';
            var fromDate = document.getElementById('<%= txtFromDate.ClientID %>');
            var toDate      = document.getElementById('<%= txtToDate.ClientID %>');
            var dateRange = (fromDate && toDate)
                ? 'Period: ' + fromDate.value + '  to  ' + toDate.value
                : '';
            var generated = 'Generated: ' + new Date().toLocaleString('en-IN');

            var pdfContainer = document.createElement('div');
            pdfContainer.style.fontFamily = 'Arial, sans-serif';
            pdfContainer.style.padding = '0';
            pdfContainer.style.background = '#fff';

            pdfContainer.innerHTML =
                '<div style="background:linear-gradient(135deg,#4f46e5,#6366f1);color:#fff;' +
                'padding:18px 24px;border-radius:8px 8px 0 0;margin-bottom:0;">' +
                '<div style="font-size:18px;font-weight:800;letter-spacing:.5px;margin-bottom:4px;">' +
                'JGG VENTURES MANAGEMENT SYSTEM' +
                '</div>' +
                '<div style="font-size:13px;font-weight:600;opacity:.92;margin-bottom:6px;">' +
                titleText +
                '</div>' +
                '<div style="font-size:10px;opacity:.78;display:flex;justify-content:space-between;flex-wrap:wrap;gap:4px;">' +
                '<span>' + dateRange + '</span>' +
                '<span>' + generated + '</span>' +
                '</div>' +
                '</div>' +
                '<div style="border:1px solid #e2e8f0;border-top:none;border-radius:0 0 8px 8px;overflow:hidden;">' +
                tableWrap.innerHTML +
                '</div>';

            var styleTag = document.createElement('style');
            styleTag.textContent = getPDFTableCSS();
            pdfContainer.prepend(styleTag);

            var opt = {
                margin: [6, 6, 6, 6],
                filename: titleText.replace(/\s+/g, '_') + '_' + new Date().getTime() + '.pdf',
                image: { type: 'jpeg', quality: 0.98 },
                html2canvas: { scale: 2, useCORS: true },
                jsPDF: { unit: 'mm', format: 'a4', orientation: 'landscape' }
            };

            html2pdf().set(opt).from(pdfContainer).save();
        }

        function getPrintCSS() {
            return [
                'body { font-family: Arial, sans-serif; margin: 20px; color: #1e293b; }',
                '.ph-wrap  { margin-bottom: 18px; }',
                '.ph-company { font-size: 20px; font-weight: 800; color: #4f46e5; letter-spacing: .4px; margin-bottom: 4px; }',
                '.ph-title   { font-size: 15px; font-weight: 700; color: #1e293b; margin-bottom: 6px; }',
                '.ph-meta    { font-size: 11px; color: #64748b; display: flex; justify-content: space-between; flex-wrap: wrap; gap: 4px; margin-bottom: 8px; }',
                '.ph-hr      { border: none; border-top: 2px solid #4f46e5; margin: 0 0 16px; }',
                'table { width: 100%; border-collapse: collapse; font-size: 12px; }',
                'th    { background: #4f46e5 !important; color: #fff !important; font-weight: 700; padding: 10px 12px; text-align: left; text-transform: uppercase; font-size: 11px; letter-spacing: .4px; }',
                'td    { padding: 8px 12px; border-bottom: 1px solid #e2e8f0; color: #1e293b; vertical-align: middle; }',
                'tr:nth-child(even) td { background: #f8fafc; }',
                '.grid-pager { display: none !important; }'
            ].join('\n');
        }

        function getPDFTableCSS() {
            return [
                'table { width:100%; border-collapse:collapse; font-size:11px; }',
                'th { background:#4f46e5 !important; color:#fff !important; padding:9px 11px; text-align:left; font-size:10px; text-transform:uppercase; letter-spacing:.3px; }',
                'td { padding:7px 11px; border-bottom:1px solid #e2e8f0; }',
                'tr:nth-child(even) td { background:#f8fafc; }',
                '.grid-pager { display:none !important; }'
            ].join('\n');
        }
    </script>

    <style>
        /* =====================================================================
           CSS Variables
           ===================================================================== */
        :root {
            --primary:      #4f46e5;
            --primary-dk:   #3730a3;
            --card-bg:      #fff;
            --border:       #e2e8f0;
            --text:         #1e293b;
            --text-muted:   #64748b;
            --radius:       12px;
            --shadow:       0 4px 24px rgba(0,0,0,.08);
            --transition:   .18s ease;
        }

        /* =====================================================================
           Layout
           ===================================================================== */
        .report-container   { max-width: 1280px; margin: 0 auto; padding: 24px 16px; }
        .report-header      { background: linear-gradient(135deg, var(--primary), var(--primary-dk));
                              color: #fff; padding: 28px 32px; border-radius: var(--radius);
                              margin-bottom: 24px; box-shadow: var(--shadow); }
        .report-header h1   { margin: 0 0 6px; font-size: 1.75rem; font-weight: 800; letter-spacing: .3px; }
        .report-header p    { margin: 0; opacity: .82; font-size: .95rem; }

        /* =====================================================================
           Filter Section
           ===================================================================== */
        .filter-section     { background: var(--card-bg); border-radius: var(--radius);
                              padding: 24px 28px; margin-bottom: 20px; box-shadow: var(--shadow); }
        .filter-row         { display: flex; flex-wrap: wrap; gap: 16px; align-items: flex-end; }
        .filter-group       { display: flex; flex-direction: column; gap: 6px;
                              min-width: 160px; flex: 1; }
        .filter-group label { font-size: .8rem; font-weight: 600; color: var(--text-muted);
                              text-transform: uppercase; letter-spacing: .5px; }
        .form-control       { border: 1.5px solid var(--border); border-radius: 8px;
                              padding: 9px 12px; font-size: .9rem; color: var(--text);
                              transition: border-color var(--transition), box-shadow var(--transition);
                              background: #fff; }
        .form-control:focus { border-color: var(--primary); box-shadow: 0 0 0 3px rgba(79,70,229,.12); outline: none; }
        .filter-actions     { display: flex; gap: 10px; }

        /* =====================================================================
           Buttons
           ===================================================================== */
        .btn { display: inline-flex; align-items: center; gap: 6px;
               padding: 10px 20px; border-radius: 8px; font-size: .875rem;
               font-weight: 600; cursor: pointer; border: none;
               transition: background var(--transition), transform var(--transition), box-shadow var(--transition); }
        .btn:active { transform: translateY(1px); }
        .btn-primary   { background: var(--primary); color: #fff; }
        .btn-primary:hover   { background: var(--primary-dk); box-shadow: 0 4px 12px rgba(79,70,229,.35); }
        .btn-secondary { background: #f1f5f9; color: var(--text); }
        .btn-secondary:hover { background: #e2e8f0; }
        .btn-info      { background: #0ea5e9; color: #fff; }
        .btn-info:hover      { background: #0284c7; }
        .btn-success   { background: #16a34a; color: #fff; }
        .btn-success:hover   { background: #15803d; }

        /* =====================================================================
           Statistics Section
           ===================================================================== */
        .statistics-section { display: grid; grid-template-columns: repeat(4, 1fr);
                              gap: 16px; margin-bottom: 20px; }
        .stat-card          { background: var(--card-bg); border-radius: var(--radius);
                              padding: 20px; box-shadow: var(--shadow);
                              display: flex; align-items: center; gap: 16px;
                              border-left: 4px solid transparent; }
        .stat-card:nth-child(1) { border-color: var(--primary); }
        .stat-card:nth-child(2) { border-color: #0ea5e9; }
        .stat-card:nth-child(3) { border-color: #16a34a; }
        .stat-card:nth-child(4) { border-color: #f59e0b; }
        .stat-icon          { width: 48px; height: 48px; border-radius: 12px;
                              display: flex; align-items: center; justify-content: center;
                              font-size: 1.25rem; flex-shrink: 0; }
        .stat-icon.total    { background: rgba(79,70,229,.1);  color: var(--primary); }
        .stat-icon.count    { background: rgba(14,165,233,.1); color: #0ea5e9; }
        .stat-icon.average  { background: rgba(22,163,74,.1);  color: #16a34a; }
        .stat-icon.tax      { background: rgba(245,158,11,.1); color: #f59e0b; }
        .stat-content h3    { margin: 0 0 4px; font-size: .78rem; font-weight: 600;
                              color: var(--text-muted); text-transform: uppercase; letter-spacing: .4px; }
        .stat-value         { margin: 0; font-size: 1.25rem; font-weight: 800; color: var(--text); }

        /* =====================================================================
           Actions Section
           ===================================================================== */
        .actions-section    { display: flex; gap: 12px; flex-wrap: wrap;
                              margin-bottom: 20px; }

        /* =====================================================================
           Report Data Section
           ===================================================================== */
        .report-data-section { background: var(--card-bg); border-radius: var(--radius);
                               padding: 24px 28px; box-shadow: var(--shadow); }
        .report-title-bar    { display: flex; align-items: center; justify-content: space-between;
                               margin-bottom: 20px; flex-wrap: wrap; gap: 10px; }
        .report-title-bar h2 { margin: 0; font-size: 1.15rem; font-weight: 700; color: var(--text);
                               display: flex; align-items: center; gap: 8px; }
        .record-count-badge  { background: var(--primary); color: #fff; font-size: .75rem;
                               font-weight: 700; padding: 4px 12px; border-radius: 20px; }

        /* =====================================================================
           Table
           ===================================================================== */
        .table-responsive   { overflow-x: auto; border-radius: 10px; border: 1px solid var(--border); }
        .report-grid        { width: 100%; border-collapse: collapse; font-size: .875rem; }
        .report-grid .grid-header th {
            background: linear-gradient(135deg, var(--primary), var(--primary-dk));
            color: #fff; font-weight: 700; font-size: .78rem; text-transform: uppercase;
            letter-spacing: .6px; padding: 14px 16px; white-space: nowrap;
            border: none; text-align: left; position: sticky; top: 0; z-index: 1; }
        .report-grid .grid-header th + th { border-left: 1px solid rgba(255,255,255,.12); }
        .grid-row td,
        .grid-row-alt td    { padding: 11px 16px; border-bottom: 1px solid var(--border);
                              color: var(--text); vertical-align: middle; }
        .grid-row           { background: #fff; }
        .grid-row-alt       { background: #f8fafc; }
        .grid-row:hover td,
        .grid-row-alt:hover td { background: rgba(99,102,241,.05); transition: background var(--transition); }
        .report-grid td:first-child { font-weight: 600; color: var(--primary-dk); }

        /* =====================================================================
           Pager
           ===================================================================== */
        .report-grid .grid-pager td { padding: 14px 16px; background: #f8fafc; text-align: center; }
        .report-grid .grid-pager a,
        .report-grid .grid-pager span {
            display: inline-flex; align-items: center; justify-content: center;
            width: 34px; height: 34px; margin: 0 3px; border-radius: 8px;
            font-size: .85rem; font-weight: 600; text-decoration: none;
            transition: background var(--transition), color var(--transition); }
        .report-grid .grid-pager a { background: #fff; border: 1.5px solid var(--border); color: var(--text); }
        .report-grid .grid-pager a:hover { background: var(--primary); border-color: var(--primary); color: #fff; }
        .report-grid .grid-pager span { background: var(--primary); color: #fff; border: 1.5px solid var(--primary); }

        /* =====================================================================
           Empty / No-data
           ===================================================================== */
        .empty-grid         { text-align: center; padding: 48px 24px; color: var(--text-muted); }
        .empty-grid i       { font-size: 2.5rem; margin-bottom: 12px; display: block; }
        .no-data-message    { display: block; text-align: center; padding: 48px 24px;
                              color: var(--text-muted); font-size: 1rem;
                              background: var(--card-bg); border-radius: var(--radius);
                              border: 2px dashed var(--border); }

        /* =====================================================================
           GST badges
           ===================================================================== */
        .gst-badge          { display: inline-block; padding: 2px 10px; border-radius: 20px;
                              font-size: .75rem; font-weight: 700; }
        .gst-0  { background: #f1f5f9; color: #64748b; }
        .gst-5  { background: #ecfdf5; color: #16a34a; }
        .gst-12 { background: #eff6ff; color: #2563eb; }
        .gst-18 { background: #fff7ed; color: #ea580c; }
        .gst-28 { background: #fef2f2; color: #dc2626; }

        /* =====================================================================
           Income / Opening badges
           ===================================================================== */
        .income-badge       { display: inline-block; padding: 3px 10px; border-radius: 20px;
                              font-size: .75rem; font-weight: 700;
                              background: #ecfdf5; color: #16a34a; }
        .opening-badge      { display: inline-block; padding: 3px 10px; border-radius: 20px;
                              font-size: .75rem; font-weight: 700;
                              background: #eff6ff; color: #2563eb; }

        /* =====================================================================
           Responsive
           ===================================================================== */
        @media (max-width: 768px) {
            .report-header      { padding: 22px 20px; }
            .report-header h1   { font-size: 1.4rem; }
            .filter-section,
            .report-data-section{ padding: 18px 14px; }
            .filter-row         { gap: 12px; }
            .filter-group       { min-width: 100%; flex: 1 1 100%; }
            .filter-actions     { flex-direction: row; }
            .statistics-section { grid-template-columns: 1fr 1fr; }
        }
        @media (max-width: 480px) {
            .statistics-section { grid-template-columns: 1fr; }
            .actions-section    { flex-direction: column; }
            .btn                { width: 100%; justify-content: center; }
        }

        /* =====================================================================
           Print
           ===================================================================== */
        @media print {
            body > *                    { display: none !important; }
            #printableTable,
            #printableTable *           { display: revert !important; }
            .grid-pager                 { display: none !important; }
            .report-grid                { font-size: 11pt; }
            .report-grid .grid-header th {
                background: #4f46e5 !important;
                -webkit-print-color-adjust: exact;
                print-color-adjust: exact; }
            .grid-row td,
            .grid-row-alt td            { padding: 7pt 10pt; }
        }
    </style>
</asp:Content>
