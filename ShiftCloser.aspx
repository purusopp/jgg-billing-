<%@ Page Title="Shift Closer" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ShiftCloser.aspx.cs" Inherits="TaskManagement.ShiftCloser" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <link rel="stylesheet" href="~/Styles/ShiftCloser.css" />
    <style>
        /* ═══════════════════════════════════════════════════════════════════════════
   ShiftCloser.css  |  JGG Ventures – Shift Closing System
   ═══════════════════════════════════════════════════════════════════════════ */

@import url('https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Sans:wght@300;400;500;600&display=swap');

:root {
    --navy:        #0d1b2a;
    --navy-mid:    #132033;
    --navy-light:  #1e3050;
    --navy-card:   #162640;
    --gold:        #f5a623;
    --gold-light:  #ffc355;
    --gold-muted:  #e8942010;
    --green:       #27ae60;
    --red:         #e74c3c;
    --blue:        #3498db;
    --text-bright: #f0f4f8;
    --text-mid:    #a8bbd0;
    --text-dim:    #5a7a95;
    --border:      #1e3a55;
    --radius:      12px;
    --radius-sm:   8px;
    --shadow:      0 4px 24px rgba(0,0,0,0.35);
    --shadow-card: 0 8px 32px rgba(0,0,0,0.4);
    --font-head:   'Syne', sans-serif;
    --font-body:   'DM Sans', sans-serif;
    --transition:  0.22s ease;
}

*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

body {
    background-color: var(--navy);
    color: var(--text-bright);
    font-family: var(--font-body);
    font-size: 14px;
    line-height: 1.6;
}

.shift-container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 28px 24px 60px;
    animation: fadeSlideUp 0.45s ease both;
}

@keyframes fadeSlideUp {
    from { opacity: 0; transform: translateY(18px); }
    to   { opacity: 1; transform: translateY(0); }
}

/* ── Header ─────────────────────────────────────────────────────────────── */
.shift-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 16px;
    padding: 22px 28px;
    background: linear-gradient(135deg, var(--navy-card) 0%, #1a3355 100%);
    border: 1px solid var(--border);
    border-radius: var(--radius);
    margin-bottom: 28px;
    box-shadow: var(--shadow-card);
    position: relative;
    overflow: hidden;
}

.shift-header::before {
    content: '';
    position: absolute;
    top: 0; right: 0;
    width: 220px; height: 100%;
    background: radial-gradient(ellipse at right center, rgba(245,166,35,0.12) 0%, transparent 70%);
    pointer-events: none;
}

.shift-header h1 {
    font-family: var(--font-head);
    font-size: 1.6rem;
    font-weight: 800;
    color: var(--text-bright);
    letter-spacing: -0.3px;
    white-space: nowrap;
}

.shift-header h1 i { color: var(--gold); margin-right: 10px; }

.shift-info {
    display: flex;
    gap: 12px;
    flex-wrap: wrap;
    align-items: center;
}

.shift-date,
.shift-time,
.current-time-display {
    background: rgba(255,255,255,0.06);
    border: 1px solid var(--border);
    border-radius: 30px;
    padding: 6px 14px;
    font-size: 13px;
    color: var(--text-mid);
    font-weight: 500;
    white-space: nowrap;
}

.shift-date span,
.shift-time span,
.current-time-display span { color: var(--gold); font-weight: 600; }

/* ── Button Group — FIXED ALIGNMENT ─────────────────────────────────────── */
.button-group {
    display: flex;
    flex-direction: row;
    gap: 10px;
    flex-wrap: nowrap;
    align-items: center;
    justify-content: flex-end;
    flex-shrink: 0;
}

.btn {
    padding: 10px 18px;
    border: none;
    border-radius: var(--radius-sm);
    font-family: var(--font-body);
    font-size: 13px;
    font-weight: 600;
    cursor: pointer;
    transition: all var(--transition);
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 7px;
    text-transform: uppercase;
    letter-spacing: 0.5px;
    white-space: nowrap;
    height: 40px;
    min-width: 90px;
}

.btn-primary {
    background: linear-gradient(135deg, var(--gold) 0%, #ffc355 100%);
    color: #1a1a1a;
    box-shadow: 0 4px 15px rgba(245,166,35,0.3);
}

.btn-primary:hover:not(:disabled) {
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(245,166,35,0.4);
}

.btn-primary:disabled,
.btn-primary.disabled {
    background: #3a4a5a;
    color: #6b7e90;
    cursor: not-allowed;
    box-shadow: none;
    opacity: 0.7;
    transform: none !important;
}

.btn-secondary {
    background: var(--navy-light);
    color: var(--text-bright);
    border: 1px solid var(--border);
}

.btn-secondary:hover {
    background: #253550;
    border-color: var(--gold);
}

.btn-danger {
    background: linear-gradient(135deg, var(--red) 0%, #c0392b 100%);
    color: white;
    box-shadow: 0 4px 15px rgba(231,76,60,0.3);
}

.btn-danger:hover:not(:disabled) {
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(231,76,60,0.4);
}

/* ── Close Shift button: special orange/amber when active ─────────────── */
.btn-close-shift-active {
    background: linear-gradient(135deg, #ff6b35 0%, #e74c3c 100%) !important;
    color: #fff !important;
    box-shadow: 0 4px 15px rgba(255, 107, 53, 0.4) !important;
    animation: pulseGlow 2s infinite;
}

@keyframes pulseGlow {
    0%, 100% { box-shadow: 0 4px 15px rgba(255,107,53,0.4); }
    50%       { box-shadow: 0 4px 25px rgba(255,107,53,0.7); }
}

/* ── Time restriction badge ─────────────────────────────────────────── */
.time-badge {
    font-size: 11px;
    font-weight: 600;
    padding: 3px 10px;
    border-radius: 20px;
    white-space: nowrap;
}

.time-badge.allowed  { background: rgba(39,174,96,0.2);  color: #27ae60; border: 1px solid #27ae60; }
.time-badge.blocked  { background: rgba(231,76,60,0.15); color: #e74c3c; border: 1px solid #e74c3c; }
.time-badge.waiting  { background: rgba(245,166,35,0.15);color: var(--gold); border: 1px solid var(--gold); }

/* ── Summary Cards ──────────────────────────────────────────────────────── */
.summary-cards {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 16px;
    margin-bottom: 28px;
}

@media (max-width: 900px) { .summary-cards { grid-template-columns: repeat(2,1fr); } }
@media (max-width: 520px) { .summary-cards { grid-template-columns: 1fr; } }

.summary-card {
    background: var(--navy-card);
    border: 1px solid var(--border);
    border-radius: var(--radius);
    padding: 20px 22px;
    display: flex;
    align-items: center;
    gap: 16px;
    transition: transform var(--transition), box-shadow var(--transition);
    box-shadow: var(--shadow);
    position: relative;
    overflow: hidden;
}

.summary-card::after {
    content: '';
    position: absolute;
    bottom: 0; left: 0; right: 0;
    height: 3px;
    border-radius: 0 0 var(--radius) var(--radius);
    transition: opacity var(--transition);
}

.summary-card:hover { transform: translateY(-3px); box-shadow: 0 12px 40px rgba(0,0,0,0.45); }

.summary-card.cash::after   { background: var(--green); }
.summary-card.upi::after    { background: var(--blue); }
.summary-card.card::after   { background: #9b59b6; }
.summary-card.total::after  { background: var(--gold); }
.summary-card.green::after  { background: var(--green); }

.card-icon {
    width: 48px; height: 48px;
    border-radius: 12px;
    display: flex; align-items: center; justify-content: center;
    font-size: 20px;
    flex-shrink: 0;
}

.summary-card.cash  .card-icon { background: rgba(39,174,96,0.15);  color: var(--green); }
.summary-card.upi   .card-icon { background: rgba(52,152,219,0.15); color: var(--blue); }
.summary-card.card  .card-icon { background: rgba(155,89,182,0.15); color: #9b59b6; }
.summary-card.total .card-icon { background: rgba(245,166,35,0.15); color: var(--gold); }
.summary-card.green .card-icon { background: rgba(39,174,96,0.15);  color: var(--green); }

.card-content h3 {
    font-size: 11px;
    font-weight: 600;
    text-transform: uppercase;
    letter-spacing: 1px;
    color: var(--text-dim);
    margin-bottom: 4px;
}

.card-content .amount {
    font-family: var(--font-head);
    font-size: 1.4rem;
    font-weight: 700;
    color: var(--text-bright);
}

/* ── Day Sales Detail Section ───────────────────────────────────────────── */
.day-sales-section {
    background: var(--navy-card);
    border: 1px solid var(--border);
    border-radius: var(--radius);
    padding: 20px 24px;
    margin-bottom: 28px;
    box-shadow: var(--shadow);
}

.day-sales-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 16px;
    padding-bottom: 12px;
    border-bottom: 2px solid var(--border);
    flex-wrap: wrap;
    gap: 10px;
}

.day-sales-header h2 {
    font-family: var(--font-head);
    font-size: 1rem;
    font-weight: 700;
    color: var(--text-bright);
}

.day-sales-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 12px;
    margin-bottom: 16px;
}

@media (max-width: 700px) { .day-sales-grid { grid-template-columns: 1fr 1fr; } }
@media (max-width: 420px) { .day-sales-grid { grid-template-columns: 1fr; } }

.day-stat-item {
    background: rgba(255,255,255,0.03);
    border: 1px solid var(--border);
    border-radius: var(--radius-sm);
    padding: 14px 16px;
    display: flex;
    flex-direction: column;
    gap: 4px;
}

.day-stat-label {
    font-size: 11px;
    text-transform: uppercase;
    letter-spacing: 0.8px;
    color: var(--text-dim);
    font-weight: 600;
}

.day-stat-value {
    font-family: var(--font-head);
    font-size: 1.1rem;
    font-weight: 700;
    color: var(--text-bright);
}

.day-stat-value.green { color: var(--green); }
.day-stat-value.gold  { color: var(--gold); }
.day-stat-value.red   { color: var(--red); }

/* ── Data Tables ────────────────────────────────────────────────────────── */
.data-section { margin-bottom: 28px; }

.section-title {
    font-family: var(--font-head);
    font-size: 1.1rem;
    font-weight: 700;
    color: var(--text-bright);
    margin-bottom: 16px;
    padding-bottom: 12px;
    border-bottom: 2px solid var(--border);
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 8px;
}

.section-title-actions { display: flex; gap: 8px; }

.btn-icon {
    background: var(--navy-light);
    border: 1px solid var(--border);
    color: var(--text-mid);
    padding: 6px 12px;
    border-radius: 6px;
    cursor: pointer;
    font-size: 12px;
    transition: all var(--transition);
    display: inline-flex;
    align-items: center;
    gap: 5px;
}

.btn-icon:hover { background: #253550; color: var(--gold); border-color: var(--gold); }

.data-table {
    width: 100%;
    border-collapse: collapse;
    background: var(--navy-card);
    border: 1px solid var(--border);
    border-radius: var(--radius-sm);
    overflow: hidden;
    box-shadow: var(--shadow);
}

.data-table thead {
    background: linear-gradient(90deg, #1a3355 0%, #162640 100%);
    border-bottom: 2px solid var(--border);
}

.data-table th {
    padding: 14px 16px;
    text-align: left;
    font-weight: 600;
    color: var(--gold);
    font-size: 12px;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

.data-table tbody tr {
    border-bottom: 1px solid var(--border);
    transition: background-color var(--transition);
}

.data-table tbody tr:hover { background-color: rgba(255,163,35,0.05); }

.data-table td {
    padding: 12px 16px;
    color: var(--text-mid);
    font-size: 13px;
}

/* ── Alert / Confirm Overlay ─────────────────────────────────────────────── */
#shiftAlertOverlay {
    display: none;
    position: fixed;
    inset: 0;
    background: rgba(0,0,0,0.75);
    z-index: 9999;
    align-items: center;
    justify-content: center;
}

#shiftAlertOverlay.active { display: flex; }

.shift-alert-box {
    background: var(--navy-card);
    border: 2px solid var(--gold);
    border-radius: var(--radius);
    padding: 36px 40px;
    max-width: 460px;
    width: 90%;
    text-align: center;
    box-shadow: 0 20px 60px rgba(0,0,0,0.6);
    animation: bounceIn 0.3s ease both;
}

@keyframes bounceIn {
    0%   { transform: scale(0.85); opacity: 0; }
    70%  { transform: scale(1.04); opacity: 1; }
    100% { transform: scale(1); }
}

.shift-alert-icon { font-size: 3rem; margin-bottom: 12px; }

.shift-alert-box h3 {
    font-family: var(--font-head);
    font-size: 1.3rem;
    font-weight: 800;
    color: var(--text-bright);
    margin-bottom: 10px;
}

.shift-alert-box p {
    color: var(--text-mid);
    font-size: 14px;
    margin-bottom: 8px;
    line-height: 1.6;
}

.shift-alert-summary {
    background: rgba(245,166,35,0.08);
    border: 1px solid rgba(245,166,35,0.25);
    border-radius: 8px;
    padding: 14px 16px;
    margin: 16px 0;
    text-align: left;
}

.shift-alert-summary-row {
    display: flex;
    justify-content: space-between;
    padding: 4px 0;
    font-size: 13px;
    color: var(--text-mid);
    border-bottom: 1px solid rgba(255,255,255,0.05);
}

.shift-alert-summary-row:last-child { border-bottom: none; }
.shift-alert-summary-row span:last-child { color: var(--text-bright); font-weight: 600; }

.shift-alert-summary-row.total-row { color: var(--gold); }
.shift-alert-summary-row.total-row span:last-child { color: var(--gold); }

.shift-alert-actions {
    display: flex;
    gap: 12px;
    justify-content: center;
    margin-top: 20px;
}

.btn-alert-cancel {
    padding: 10px 24px;
    border-radius: var(--radius-sm);
    font-size: 13px;
    font-weight: 600;
    cursor: pointer;
    background: var(--navy-light);
    color: var(--text-bright);
    border: 1px solid var(--border);
    transition: all var(--transition);
}

.btn-alert-cancel:hover { border-color: var(--gold); background: #253550; }

.btn-alert-confirm {
    padding: 10px 24px;
    border-radius: var(--radius-sm);
    font-size: 13px;
    font-weight: 600;
    cursor: pointer;
    background: linear-gradient(135deg, #ff6b35 0%, #e74c3c 100%);
    color: white;
    border: none;
    box-shadow: 0 4px 15px rgba(231,76,60,0.35);
    transition: all var(--transition);
}

.btn-alert-confirm:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(231,76,60,0.5); }

/* Print-friendly styles */
@media print {
    .shift-header .button-group, .btn, #shiftAlertOverlay { display: none !important; }
    .data-table { box-shadow: none; border: 1px solid #ccc; }
    .data-table th { background: #f0f0f0 !important; color: #333 !important; }
    .data-table td { color: #000 !important; }
    body { background: white; color: black; }
    .day-sales-section { background: white; border: 1px solid #ccc; }
    .day-stat-item { border: 1px solid #ddd; }
}

/* ── Modal for PDF Preview ──────────────────────────────────────────────── */
#pdfModalOverlay {
    display: none;
    position: fixed;
    top: 0; left: 0; right: 0; bottom: 0;
    background: rgba(0,0,0,0.7);
    z-index: 9998;
    opacity: 0;
    transition: opacity var(--transition);
}

#pdfModalOverlay.active {
    display: flex;
    align-items: center;
    justify-content: center;
    opacity: 1;
}

.pdf-modal-content {
    background: var(--navy-card);
    border: 2px solid var(--border);
    border-radius: var(--radius);
    max-width: 90%;
    max-height: 90vh;
    overflow-y: auto;
    box-shadow: var(--shadow-card);
    animation: slideUp 0.3s ease both;
}

@keyframes slideUp {
    from { transform: translateY(30px); opacity: 0; }
    to { transform: translateY(0); opacity: 1; }
}

.pdf-modal-actions {
    display: flex;
    justify-content: center;
    gap: 12px;
    margin-top: 20px;
    flex-wrap: wrap;
}

.btn-modal {
    padding: 12px 24px;
    border: none;
    border-radius: 8px;
    font-weight: 600;
    cursor: pointer;
    font-size: 14px;
    transition: all var(--transition);
}

.btn-modal-cancel {
    background: var(--navy-light);
    color: var(--text-bright);
    border: 1px solid var(--border);
}

.btn-modal-cancel:hover { background: #253550; border-color: var(--gold); }

.btn-modal-download {
    background: linear-gradient(135deg, var(--gold) 0%, #ffc355 100%);
    color: #1a1a1a;
    box-shadow: 0 4px 15px rgba(245,166,35,0.3);
}

.btn-modal-download:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(245,166,35,0.4); }

#pdfReceiptContent {
    background: white;
    color: #1a1a1a;
    padding: 40px;
    font-family: 'Helvetica Neue', Arial, sans-serif;
    line-height: 1.5;
}

.receipt-header { text-align: center; margin-bottom: 24px; border-bottom: 2px solid #0d1b2a; padding-bottom: 16px; }
.receipt-header h2 { font-size: 24px; font-weight: 700; color: #0d1b2a; margin: 0 0 8px 0; }

.receipt-meta { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; margin-bottom: 24px; font-size: 13px; }

.meta-item { background: #f5f5f5; padding: 12px; border-radius: 6px; }
.meta-label { color: #666; font-weight: 600; margin-bottom: 4px; }
.meta-value { color: #0d1b2a; font-weight: 500; }

.receipt-section-title { font-size: 13px; font-weight: 700; text-transform: uppercase; color: #0d1b2a; margin: 20px 0 12px; padding-bottom: 8px; border-bottom: 1px solid #ddd; }

.receipt-table { width: 100%; border-collapse: collapse; margin-bottom: 16px; font-size: 12px; }
.receipt-table th { background: #f5f5f5; padding: 10px; text-align: left; font-weight: 600; color: #0d1b2a; border-bottom: 2px solid #ddd; }
.receipt-table th.right, .receipt-table td.right { text-align: right; }
.receipt-table td { padding: 8px 10px; border-bottom: 1px solid #eee; color: #333; }

.receipt-totals { background: #f9f9f9; padding: 16px; border-radius: 6px; margin: 20px 0; }
.totals-row { display: flex; justify-content: space-between; padding: 10px 0; border-bottom: 1px solid #eee; font-size: 13px; }
.totals-row.net { background: #0d1b2a; color: white; padding: 12px; border: none; border-radius: 4px; font-weight: 700; margin-top: 12px; }
.totals-row.cash-in-hand-row { background: rgba(39,174,96,0.1); font-weight: 600; }
.t-label { color: #555; }
.t-value { color: #0d1b2a; font-weight: 600; }

.receipt-footer { text-align: center; font-size: 11px; color: #999; margin-top: 20px; padding-top: 16px; border-top: 1px solid #ddd; }

/* ── Message box ────────────────────────────────────────────────────────── */
.message-box {
    padding: 14px 18px;
    border-radius: 8px;
    margin-bottom: 20px;
    font-weight: 500;
    display: none;
}

.message-box.show { display: block; }
.message-box.info    { background: rgba(52,152,219,0.15);  color: #3498db; border: 1px solid #3498db; }
.message-box.error   { background: rgba(231,76,60,0.15);   color: #e74c3c; border: 1px solid #e74c3c; }
.message-box.success { background: rgba(39,174,96,0.15);   color: #27ae60; border: 1px solid #27ae60; }
.message-box.warning { background: rgba(245,166,35,0.15);  color: var(--gold); border: 1px solid var(--gold); }

    </style>

    <!-- ══════════════════════════════════════════════════════════════════════════
         SHIFT CLOSER PAGE
         ══════════════════════════════════════════════════════════════════════════ -->
    <div class="shift-container">
        <asp:Label ID="lblMessage" runat="server" CssClass="message-box" ClientIDMode="Static"></asp:Label>

        <!-- ── HEADER ────────────────────────────────────────────────────────────── -->
        <div class="shift-header">
            <h1><i class="fas fa-cash-register"></i> Shift Closer</h1>

            <div class="shift-info">
                <div class="shift-date">Date: <span><asp:Label ID="lblShiftDate" runat="server" Text="—" ClientIDMode="Static"></asp:Label></span></div>
                <div class="shift-time">Start: <span><asp:Label ID="lblStartTime" runat="server" Text="—" ClientIDMode="Static"></asp:Label></span></div>
                <div class="current-time-display">Now: <span id="liveClockSpan">—</span></div>
                <span id="shiftTimeBadge" class="time-badge waiting">⏳ Waiting for 8 PM</span>
            </div>

            <!-- Button group — all buttons inline, nowrap -->
            <div class="button-group">
                <%-- Print: client-side only --%>
                <asp:Button ID="btnPrint" runat="server" CssClass="btn btn-secondary"
                    Text="🖨 Print"
                    OnClientClick="PrintShift(); return false;"
                    ClientIDMode="Static" />

                <%-- PDF: server-side download via btnDownloadPDF_Click --%>
                <asp:Button ID="btnDownloadPDF" runat="server" CssClass="btn btn-primary"
                    Text="⬇ PDF"
                    OnClick="btnDownloadPDF_Click"
                    ClientIDMode="Static" />

                <%-- Excel: server-side download via btnDownloadExcel_Click --%>
                <asp:Button ID="btnDownloadExcel" runat="server" CssClass="btn btn-secondary"
                    Text="📊 Excel"
                    OnClick="btnDownloadExcel_Click"
                    ClientIDMode="Static" />

                <%-- Close Shift: client-side guard shows alert; server-side also validates 8PM-9PM --%>
                <asp:Button ID="btnCloseShift" runat="server" CssClass="btn btn-primary disabled"
                    Text="🔒 Close Shift"
                    OnClientClick="return confirmCloseShift();"
                    OnClick="btnCloseShift_Click"
                    ClientIDMode="Static"
                    disabled="disabled" />
            </div>
        </div>

        <!-- ── DAY SALES DETAILS ───────────────────────────────────────────────── -->
        <div class="day-sales-section">
            <div class="day-sales-header">
                <h2>📅 Day Sales Details — <span id="daySalesDate">—</span></h2>
                <div style="display:flex;gap:8px;align-items:center;">
                    <button type="button" class="btn-icon" onclick="printDaySalesDetails()">🖨 Print Day Sales</button>
                </div>
            </div>
            <div class="day-sales-grid">
                <div class="day-stat-item">
                    <div class="day-stat-label">📅 Shift Date</div>
                    <div class="day-stat-value" id="ds-date">—</div>
                </div>
                <div class="day-stat-item">
                    <div class="day-stat-label">🕐 Start Time</div>
                    <div class="day-stat-value" id="ds-start">—</div>
                </div>
                <div class="day-stat-item">
                    <div class="day-stat-label">🕘 Current Time</div>
                    <div class="day-stat-value" id="ds-now">—</div>
                </div>
                <div class="day-stat-item">
                    <div class="day-stat-label">💵 Cash Sales</div>
                    <div class="day-stat-value green">₹ <asp:Label ID="lblDsCash" runat="server" Text="0.00" ClientIDMode="Static"></asp:Label></div>
                </div>
                <div class="day-stat-item">
                    <div class="day-stat-label">📱 UPI Sales</div>
                    <div class="day-stat-value gold">₹ <asp:Label ID="lblDsUpi" runat="server" Text="0.00" ClientIDMode="Static"></asp:Label></div>
                </div>
                <div class="day-stat-item">
                    <div class="day-stat-label">💳 Card Sales</div>
                    <div class="day-stat-value">₹ <asp:Label ID="lblDsCard" runat="server" Text="0.00" ClientIDMode="Static"></asp:Label></div>
                </div>
                <div class="day-stat-item">
                    <div class="day-stat-label">🛒 Total Transactions</div>
                    <div class="day-stat-value gold">
                        <asp:Label ID="lblTotalTransactions" runat="server" Text="0" ClientIDMode="Static"></asp:Label>
                    </div>
                </div>
                <div class="day-stat-item">
                    <div class="day-stat-label">💸 Total Expenses</div>
                    <div class="day-stat-value red">₹ <asp:Label ID="lblDsExpense" runat="server" Text="0.00" ClientIDMode="Static"></asp:Label></div>
                </div>
                <div class="day-stat-item">
                    <div class="day-stat-label">✅ Net Amount</div>
                    <div class="day-stat-value green">₹ <asp:Label ID="lblDsNet" runat="server" Text="0.00" ClientIDMode="Static"></asp:Label></div>
                </div>
            </div>
        </div>

        <!-- ── SUMMARY CARDS ───────────────────────────────────────────────────── -->
        <div class="summary-cards">
            <div class="summary-card cash">
                <div class="card-icon">💵</div>
                <div class="card-content">
                    <h3>Cash Sales</h3>
                    <div class="amount">₹ <asp:Label ID="lblTotalCash" runat="server" Text="0.00" ClientIDMode="Static"></asp:Label></div>
                </div>
            </div>
            <div class="summary-card upi">
                <div class="card-icon">📱</div>
                <div class="card-content">
                    <h3>UPI Sales</h3>
                    <div class="amount">₹ <asp:Label ID="lblTotalUPI" runat="server" Text="0.00" ClientIDMode="Static"></asp:Label></div>
                </div>
            </div>
            <div class="summary-card card">
                <div class="card-icon">💳</div>
                <div class="card-content">
                    <h3>Card Sales</h3>
                    <div class="amount">₹ <asp:Label ID="lblTotalCard" runat="server" Text="0.00" ClientIDMode="Static"></asp:Label></div>
                </div>
            </div>
            <div class="summary-card total">
                <div class="card-icon">💹</div>
                <div class="card-content">
                    <h3>Total Sales</h3>
                    <div class="amount">₹ <asp:Label ID="lblTotalSales" runat="server" Text="0.00" ClientIDMode="Static"></asp:Label></div>
                </div>
            </div>
        </div>

        <!-- ── SALES ITEMS DATA TABLE ────────────────────────────────────────── -->
        <div class="data-section">
            <div class="section-title">
                <span>📊 Today's Sales Items</span>
                <div class="section-title-actions">
                    <button type="button" class="btn-icon" onclick="printGridView('gvSalesItems', 'Today\'s Sales Items')">🖨 Print</button>
                    <button type="button" class="btn-icon" onclick="exportTableToExcel('gvSalesItems', 'Sales_Items')">📊 Excel</button>
                </div>
            </div>
            <asp:GridView ID="gvSalesItems" runat="server" CssClass="data-table"
                AutoGenerateColumns="true"
                EmptyDataText="No sales items found for today."
                ClientIDMode="Static">
                <HeaderStyle ForeColor="#f5a623" BackColor="#1a3355" />
                <RowStyle BackColor="#162640" ForeColor="#a8bbd0" />
                <AlternatingRowStyle BackColor="#1a2e45" ForeColor="#a8bbd0" />
            </asp:GridView>
        </div>

        <!-- ── EXPENSES DATA TABLE ────────────────────────────────────────────── -->
        <div class="data-section">
            <div class="section-title">
                <span>💸 Today's Expenses</span>
                <div class="section-title-actions">
                    <button type="button" class="btn-icon" onclick="printGridView('gvExpenses', 'Today\'s Expenses')">🖨 Print</button>
                    <button type="button" class="btn-icon" onclick="exportTableToExcel('gvExpenses', 'Expenses')">📊 Excel</button>
                </div>
            </div>
            <asp:GridView ID="gvExpenses" runat="server" CssClass="data-table"
                AutoGenerateColumns="true"
                EmptyDataText="No expenses found for today."
                ClientIDMode="Static">
                <HeaderStyle ForeColor="#f5a623" BackColor="#1a3355" />
                <RowStyle BackColor="#162640" ForeColor="#a8bbd0" />
                <AlternatingRowStyle BackColor="#1a2e45" ForeColor="#a8bbd0" />
            </asp:GridView>
        </div>

        <!-- ── FINANCIAL SUMMARY ──────────────────────────────────────────────── -->
        <div class="data-section">
            <div class="section-title">💰 Financial Summary</div>
            <div class="summary-cards" style="grid-template-columns: repeat(2,1fr);">
                <div class="summary-card total">
                    <div class="card-icon">💹</div>
                    <div class="card-content">
                        <h3>Total Expense</h3>
                        <div class="amount">₹ <asp:Label ID="lblTotalExpense" runat="server" Text="0.00" ClientIDMode="Static"></asp:Label></div>
                    </div>
                </div>
                <div class="summary-card green">
                    <div class="card-icon">✅</div>
                    <div class="card-content">
                        <h3>Net Amount</h3>
                        <div class="amount">₹ <asp:Label ID="lblNetAmount" runat="server" Text="0.00" ClientIDMode="Static"></asp:Label></div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- ══════════════════════════════════════════════════════════════════════════
         CLOSE SHIFT CONFIRMATION ALERT (8PM – 9PM)
         ══════════════════════════════════════════════════════════════════════════ -->
    <div id="shiftAlertOverlay">
        <div class="shift-alert-box">
            <div class="shift-alert-icon">🔒</div>
            <h3>Close Today's Shift?</h3>
            <p>You are about to close the shift for <strong id="alertDate">—</strong>.</p>
            <p style="font-size:12px;color:#e74c3c;margin-top:4px;">⚠️ This action cannot be undone.</p>

            <div class="shift-alert-summary">
                <div class="shift-alert-summary-row">
                    <span>💵 Cash Sales</span>
                    <span id="alert-cash">₹ 0.00</span>
                </div>
                <div class="shift-alert-summary-row">
                    <span>📱 UPI Sales</span>
                    <span id="alert-upi">₹ 0.00</span>
                </div>
                <div class="shift-alert-summary-row">
                    <span>💳 Card Sales</span>
                    <span id="alert-card">₹ 0.00</span>
                </div>
                <div class="shift-alert-summary-row">
                    <span>💸 Total Expenses</span>
                    <span id="alert-expense">₹ 0.00</span>
                </div>
                <div class="shift-alert-summary-row total-row">
                    <span>✅ Net Amount</span>
                    <span id="alert-net">₹ 0.00</span>
                </div>
            </div>

            <div class="shift-alert-actions">
                <button class="btn-alert-cancel" onclick="closeShiftAlert()">✖ Cancel</button>
                <button class="btn-alert-confirm" id="alertConfirmBtn">🔒 Yes, Close Shift</button>
            </div>
        </div>
    </div>

    <!-- ══════════════════════════════════════════════════════════════════════════
         PDF MODAL
         ══════════════════════════════════════════════════════════════════════════ -->
    <div id="pdfModalOverlay" class="pdf-modal-overlay" ClientIDMode="Static">
        <div class="pdf-modal-content">
            <div id="pdfReceiptContent" ClientIDMode="Static">
                <div class="receipt-header">
                    <h2>JGG VENTURES</h2>
                    <p style="color:#666;margin:0;">Shift Closing Report</p>
                </div>
                <div class="receipt-meta">
                    <div class="meta-item"><div class="meta-label">Shift Date</div><div class="meta-value" id="rm-date">—</div></div>
                    <div class="meta-item"><div class="meta-label">Start Time</div><div class="meta-value" id="rm-start">—</div></div>
                    <div class="meta-item"><div class="meta-label">End Time</div><div class="meta-value" id="rm-end">—</div></div>
                    <div class="meta-item"><div class="meta-label">Generated</div><div class="meta-value" id="rm-gen">—</div></div>
                </div>

                <div class="receipt-section-title">Payment Breakdown</div>
                <div class="receipt-totals">
                    <div class="totals-row"><span class="t-label">Cash Sales</span><span class="t-value" id="rm-cash">₹ 0.00</span></div>
                    <div class="totals-row"><span class="t-label">UPI Sales</span><span class="t-value" id="rm-upi">₹ 0.00</span></div>
                    <div class="totals-row"><span class="t-label">Card Sales</span><span class="t-value" id="rm-card">₹ 0.00</span></div>
                    <div class="totals-row"><span class="t-label">Total Sales</span><span class="t-value" id="rm-sales-total">₹ 0.00</span></div>
                </div>

                <div class="receipt-section-title">Items Sold</div>
                <table class="receipt-table">
                    <thead>
                        <tr>
                            <th>#</th><th>Item Name</th>
                            <th class="right">Qty</th><th class="right">Price</th><th class="right">Total</th>
                        </tr>
                    </thead>
                    <tbody id="rm-sales-body"></tbody>
                </table>

                <div class="receipt-section-title">Expenses</div>
                <table class="receipt-table">
                    <thead>
                        <tr>
                            <th>#</th><th>Item Name</th>
                            <th class="right">Qty</th><th class="right">Price</th><th class="right">Total</th>
                        </tr>
                    </thead>
                    <tbody id="rm-expense-body"></tbody>
                </table>

                <div class="receipt-section-title">Financial Summary</div>
                <div class="receipt-totals">
                    <div class="totals-row"><span class="t-label">Total Sales</span><span class="t-value" id="rm-grand">₹ 0.00</span></div>
                    <div class="totals-row"><span class="t-label">Total Expenses</span><span class="t-value" id="rm-expense">₹ 0.00</span></div>
                    <div class="totals-row"><span class="t-label">Cash Sales</span><span class="t-value" id="rm-cash-sales">₹ 0.00</span></div>
                    <div class="totals-row cash-in-hand-row">
                        <span class="t-label">💵 Cash in Hand (Cash − Expenses)</span>
                        <span class="t-value" id="rm-cash-in-hand">₹ 0.00</span>
                    </div>
                    <div class="totals-row net">
                        <span class="t-label">NET AMOUNT</span>
                        <span class="t-value" id="rm-net">₹ 0.00</span>
                    </div>
                </div>

                <div class="receipt-footer">
                    Thank you! &bull; JGG Ventures &bull; Generated by Shift Closing System
                </div>
            </div>

            <div class="pdf-modal-actions">
                <button class="btn-modal btn-modal-cancel" onclick="closePdfModal()">Cancel</button>
                <button class="btn-modal btn-modal-download" onclick="confirmDownloadPDF()">⬇ Download PDF</button>
            </div>
        </div>
    </div>


    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>
    <script>
        // ══════════════════════════════════════════════════════════════════════
        //  HELPERS
        // ══════════════════════════════════════════════════════════════════════
        function getLabel(id) {
            var el = document.getElementById(id);
            return el ? el.innerText.trim() : '—';
        }

        // ── Live clock ─────────────────────────────────────────────────────
        function updateCurrentTime() {
            var timeStr = new Date().toLocaleTimeString('en-IN', { hour: '2-digit', minute: '2-digit', second: '2-digit' });
            var el = document.getElementById('liveClockSpan');
            if (el) el.innerText = timeStr;
            var dsEl = document.getElementById('ds-now');
            if (dsEl) dsEl.innerText = timeStr;
        }
        setInterval(updateCurrentTime, 1000);
        updateCurrentTime();

        // ── Populate Day Sales static labels from server labels ─────────────
        (function populateDaySales() {
            var d = getLabel('<%= lblShiftDate.ClientID %>');
            var s = getLabel('<%= lblStartTime.ClientID %>');
            document.getElementById('daySalesDate').innerText = d;
            document.getElementById('ds-date').innerText = d;
            document.getElementById('ds-start').innerText = s;

            // Mirror totals into Day Sales section
            document.getElementById('<%= lblDsCash.ClientID %>').innerText = getLabel('<%= lblTotalCash.ClientID %>');
            document.getElementById('<%= lblDsUpi.ClientID %>').innerText = getLabel('<%= lblTotalUPI.ClientID %>');
            document.getElementById('<%= lblDsCard.ClientID %>').innerText = getLabel('<%= lblTotalCard.ClientID %>');
            document.getElementById('<%= lblDsExpense.ClientID %>').innerText = getLabel('<%= lblTotalExpense.ClientID %>');
            document.getElementById('<%= lblDsNet.ClientID %>').innerText = getLabel('<%= lblNetAmount.ClientID %>');
        })();

        // ══════════════════════════════════════════════════════════════════════
        //  8PM – 9PM RESTRICTION  (20:00 – 20:59)
        // ══════════════════════════════════════════════════════════════════════
        function checkShiftWindow() {
            var btn = document.getElementById('<%= btnCloseShift.ClientID %>');
            var badge = document.getElementById('shiftTimeBadge');
            if (!btn) return;

            var now = new Date();
            var h = now.getHours();
            var m = now.getMinutes();
            var total = h * 60 + m;

            // Window: 20:00 (8 PM) ≤ time < 21:00 (9 PM)
            var windowOpen = 20 * 60;   // 8 PM = 1200 min
            var windowClose = 21 * 60;   // 9 PM = 1260 min

            if (total >= windowOpen && total < windowClose) {
                // ✅ Within 8 PM – 9 PM window — ENABLE
                btn.disabled = false;
                btn.classList.remove('disabled');
                btn.classList.add('btn-close-shift-active');
                btn.removeAttribute('disabled');
                btn.title = 'Close the shift (8 PM – 9 PM window is open)';
                if (badge) {
                    badge.className = 'time-badge allowed';
                    badge.innerText = '✅ Shift Close Window Open';
                }
            } else {
                // ❌ Outside window — DISABLE
                btn.disabled = true;
                btn.classList.add('disabled');
                btn.classList.remove('btn-close-shift-active');
                btn.setAttribute('disabled', 'disabled');

                if (total < windowOpen) {
                    var minsLeft = windowOpen - total;
                    var hLeft = Math.floor(minsLeft / 60), mLeft = minsLeft % 60;
                    btn.title = 'Shift can only be closed between 8 PM and 9 PM';
                    if (badge) {
                        badge.className = 'time-badge waiting';
                        badge.innerText = '⏳ Opens in ' + hLeft + 'h ' + mLeft + 'm';
                    }
                } else {
                    btn.title = 'Shift close window (8 PM – 9 PM) has passed for today';
                    if (badge) {
                        badge.className = 'time-badge blocked';
                        badge.innerText = '❌ Window Closed (8-9 PM only)';
                    }
                }
            }
        }

        checkShiftWindow();
        setInterval(checkShiftWindow, 15000); // re-check every 15 s

        // ══════════════════════════════════════════════════════════════════════
        //  CLOSE SHIFT — CLIENT ALERT (shows summary before posting)
        // ══════════════════════════════════════════════════════════════════════
        function confirmCloseShift() {
            var now = new Date();
            var h = now.getHours(), m = now.getMinutes();
            var total = h * 60 + m;

            // Double-check window client-side
            if (total < 20 * 60 || total >= 21 * 60) {
                alert('⚠️ Shift can only be closed between 8 PM and 9 PM.');
                return false;
            }

            // Populate alert summary
            document.getElementById('alertDate').innerText = getLabel('<%= lblShiftDate.ClientID %>');
            document.getElementById('alert-cash').innerText = '₹ ' + getLabel('<%= lblTotalCash.ClientID %>');
            document.getElementById('alert-upi').innerText = '₹ ' + getLabel('<%= lblTotalUPI.ClientID %>');
            document.getElementById('alert-card').innerText = '₹ ' + getLabel('<%= lblTotalCard.ClientID %>');
            document.getElementById('alert-expense').innerText = '₹ ' + getLabel('<%= lblTotalExpense.ClientID %>');
            document.getElementById('alert-net').innerText = '₹ ' + getLabel('<%= lblNetAmount.ClientID %>');

            // Wire confirm button to actually submit the form
            document.getElementById('alertConfirmBtn').onclick = function () {
                document.getElementById('shiftAlertOverlay').classList.remove('active');
                // Trigger the ASP.NET postback
                __doPostBack('<%= btnCloseShift.UniqueID %>', '');
            };

            document.getElementById('shiftAlertOverlay').classList.add('active');
            return false; // prevent default postback until confirmed
        }

        function closeShiftAlert() {
            document.getElementById('shiftAlertOverlay').classList.remove('active');
        }

        // Close alert on backdrop click
        document.getElementById('shiftAlertOverlay').addEventListener('click', function (e) {
            if (e.target === this) closeShiftAlert();
        });

        // ══════════════════════════════════════════════════════════════════════
        //  PRINT FUNCTIONS
        // ══════════════════════════════════════════════════════════════════════

        // Print entire shift page
        function PrintShift() {
            window.print();
        }

        // Print a specific GridView table by its element ID
        function printGridView(tableId, title) {
            var tableEl = document.getElementById(tableId);
            if (!tableEl) { alert('Table not found: ' + tableId); return; }

            var pw = window.open('', '_blank', 'height=700,width=900');
            var html = '<!DOCTYPE html><html><head><title>' + title + ' — JGG Ventures</title>';
            html += '<style>';
            html += 'body{font-family:Arial,sans-serif;background:#fff;color:#333;padding:24px;}';
            html += 'h2{color:#0d1b2a;margin-bottom:6px;font-size:18px;}';
            html += '.meta{font-size:12px;color:#666;margin-bottom:20px;}';
            html += 'table{width:100%;border-collapse:collapse;font-size:13px;}';
            html += 'th{background:#1a3355;color:#f5a623;padding:11px 14px;text-align:left;font-size:11px;text-transform:uppercase;letter-spacing:.5px;}';
            html += 'td{padding:10px 14px;border-bottom:1px solid #eee;color:#333;}';
            html += 'tr:nth-child(even) td{background:#f9f9f9;}';
            html += 'tr:last-child td{border-bottom:2px solid #1a3355;}';
            html += '.footer{margin-top:16px;font-size:11px;color:#999;text-align:center;}';
            html += '</style></head><body>';
            html += '<h2>📊 ' + title + '</h2>';
            html += '<div class="meta">JGG Ventures &nbsp;|&nbsp; Date: ' +
                new Date().toLocaleDateString('en-IN') + ' &nbsp;|&nbsp; Time: ' +
                new Date().toLocaleTimeString('en-IN') + '</div>';
            html += tableEl.outerHTML;
            html += '<div class="footer">Printed from Shift Closer System — JGG Ventures</div>';
            html += '</body></html>';

            pw.document.write(html);
            pw.document.close();
            pw.focus();
            setTimeout(function () { pw.print(); }, 400);
        }

        // Print Day Sales Details panel
        function printDaySalesDetails() {
            var pw = window.open('', '_blank', 'height=700,width=800');
            var date = getLabel('<%= lblShiftDate.ClientID %>');
            var start = getLabel('<%= lblStartTime.ClientID %>');
            var cash  = getLabel('<%= lblTotalCash.ClientID %>');
            var upi   = getLabel('<%= lblTotalUPI.ClientID %>');
            var card  = getLabel('<%= lblTotalCard.ClientID %>');
            var total = getLabel('<%= lblTotalSales.ClientID %>');
            var exp   = getLabel('<%= lblTotalExpense.ClientID %>');
            var net   = getLabel('<%= lblNetAmount.ClientID %>');
            var txn   = getLabel('<%= lblTotalTransactions.ClientID %>');

            var rows = [
                ['📅 Shift Date',          date],
                ['🕐 Start Time',          start],
                ['💵 Cash Sales',       '₹ ' + cash],
                ['📱 UPI Sales',        '₹ ' + upi],
                ['💳 Card Sales',       '₹ ' + card],
                ['💹 Total Sales',      '₹ ' + total],
                ['🛒 Total Transactions',  txn],
                ['💸 Total Expenses',   '₹ ' + exp],
                ['✅ Net Amount',       '₹ ' + net],
            ];

            var rowsHtml = rows.map(function(r, i) {
                return '<tr style="background:' + (i % 2 === 0 ? '#fff' : '#f9f9f9') + '">' +
                       '<td style="font-weight:600;color:#333;padding:10px 16px;border-bottom:1px solid #eee;width:50%">' + r[0] + '</td>' +
                       '<td style="color:#0d1b2a;font-weight:700;padding:10px 16px;border-bottom:1px solid #eee;text-align:right">' + r[1] + '</td></tr>';
            }).join('');

            var html = '<!DOCTYPE html><html><head><title>Day Sales Details — JGG Ventures</title>';
            html += '<style>body{font-family:Arial,sans-serif;padding:30px;background:#fff;color:#333;}';
            html += 'h2{color:#0d1b2a;margin-bottom:4px;}';
            html += '.sub{font-size:12px;color:#888;margin-bottom:24px;}';
            html += 'table{width:100%;border-collapse:collapse;border:1px solid #ddd;border-radius:4px;}';
            html += 'th{background:#1a3355;color:#f5a623;padding:12px 16px;text-align:left;letter-spacing:.5px;font-size:12px;}';
            html += '.footer{margin-top:20px;font-size:11px;color:#aaa;text-align:center;}</style></head><body>';
            html += '<h2>📅 Day Sales Details</h2>';
            html += '<div class="sub">JGG Ventures &nbsp;|&nbsp; Printed: ' + new Date().toLocaleString('en-IN') + '</div>';
            html += '<table><thead><tr><th>Detail</th><th style="text-align:right">Value</th></tr></thead>';
            html += '<tbody>' + rowsHtml + '</tbody></table>';
            html += '<div class="footer">Shift Closer System — JGG Ventures</div></body></html>';

            pw.document.write(html);
            pw.document.close();
            pw.focus();
            setTimeout(function() { pw.print(); }, 400);
        }

        // ══════════════════════════════════════════════════════════════════════
        //  PDF MODAL
        // ══════════════════════════════════════════════════════════════════════
        function openPdfModal() {
            populateModal();
            document.getElementById('pdfModalOverlay').classList.add('active');
        }

        function closePdfModal() {
            document.getElementById('pdfModalOverlay').classList.remove('active');
        }

        document.getElementById('pdfModalOverlay').addEventListener('click', function(e) {
            if (e.target === this) closePdfModal();
        });

        function populateModal() {
            document.getElementById('rm-date').innerText  = getLabel('<%= lblShiftDate.ClientID %>');
            document.getElementById('rm-start').innerText = getLabel('<%= lblStartTime.ClientID %>');
            document.getElementById('rm-end').innerText   = new Date().toLocaleTimeString('en-IN', { hour: '2-digit', minute: '2-digit' });
            document.getElementById('rm-gen').innerText   = new Date().toLocaleString('en-IN', { day: '2-digit', month: 'short', year: 'numeric', hour: '2-digit', minute: '2-digit' });

            document.getElementById('rm-cash').innerText  = '₹ ' + getLabel('<%= lblTotalCash.ClientID %>');
            document.getElementById('rm-upi').innerText   = '₹ ' + getLabel('<%= lblTotalUPI.ClientID %>');
            document.getElementById('rm-card').innerText  = '₹ ' + getLabel('<%= lblTotalCard.ClientID %>');
            document.getElementById('rm-grand').innerText = '₹ ' + getLabel('<%= lblTotalSales.ClientID %>');
            document.getElementById('rm-expense').innerText = '₹ ' + getLabel('<%= lblTotalExpense.ClientID %>');
            document.getElementById('rm-net').innerText   = '₹ ' + getLabel('<%= lblNetAmount.ClientID %>');

            var cashSales = parseFloat(getLabel('<%= lblTotalCash.ClientID %>').replace(/[^\d.]/g, '')) || 0;
            var totalExp  = parseFloat(getLabel('<%= lblTotalExpense.ClientID %>').replace(/[^\d.]/g, '')) || 0;
            var cashInHand = cashSales - totalExp;
            document.getElementById('rm-cash-sales').innerText   = '₹ ' + cashSales.toFixed(2);
            document.getElementById('rm-cash-in-hand').innerText = '₹ ' + cashInHand.toFixed(2);

            // Sales grid → modal table
            var salesBody = document.getElementById('rm-sales-body');
            salesBody.innerHTML = '';
            var salesGrid = document.querySelector('#<%= gvSalesItems.ClientID %> tbody');
            if (salesGrid) {
                var idx = 1, totalAmt = 0;
                salesGrid.querySelectorAll('tr').forEach(function(row) {
                    var cells = row.querySelectorAll('td');
                    if (cells.length >= 5) {
                        var tr = document.createElement('tr');
                        var tdNo = document.createElement('td'); tdNo.innerText = idx++; tr.appendChild(tdNo);
                        for (var i = 0; i < 4; i++) {
                            var td = document.createElement('td');
                            td.innerText = cells[i].innerText.trim();
                            if (i >= 2) td.className = 'right';
                            tr.appendChild(td);
                        }
                        salesBody.appendChild(tr);
                        totalAmt += parseFloat(cells[4].innerText.replace(/[^\d.]/g, '')) || 0;
                    } else if (cells.length === 1) {
                        var tr = document.createElement('tr');
                        var td = document.createElement('td');
                        td.colSpan = 5; td.style.textAlign = 'center'; td.style.color = '#999'; td.style.padding = '10px';
                        td.innerText = cells[0].innerText.trim();
                        tr.appendChild(td); salesBody.appendChild(tr);
                    }
                });
                document.getElementById('rm-sales-total').innerText = '₹ ' + totalAmt.toFixed(2);
            }

            // Expense grid → modal table
            var expBody = document.getElementById('rm-expense-body');
            expBody.innerHTML = '';
            var expGrid = document.querySelector('#<%= gvExpenses.ClientID %> tbody');
            if (expGrid) {
                var sno = 1;
                expGrid.querySelectorAll('tr').forEach(function(row) {
                    var cells = row.querySelectorAll('td');
                    if (cells.length >= 5) {
                        var tr = document.createElement('tr');
                        var tdSno = document.createElement('td'); tdSno.innerText = sno++; tr.appendChild(tdSno);
                        for (var i = 1; i < 5; i++) {
                            var td = document.createElement('td');
                            td.innerText = cells[i].innerText.trim();
                            if (i >= 2) td.className = 'right';
                            tr.appendChild(td);
                        }
                        expBody.appendChild(tr);
                    } else {
                        var tr = document.createElement('tr');
                        var td = document.createElement('td');
                        td.colSpan = 5; td.style.textAlign = 'center'; td.style.color = '#999'; td.style.padding = '10px';
                        td.innerText = 'No expenses found';
                        tr.appendChild(td); expBody.appendChild(tr);
                    }
                });
            }
        }

        function confirmDownloadPDF() {
            var shiftDate = getLabel('<%= lblShiftDate.ClientID %>').replace(/\//g, '-') || 'Shift';
            var opt = {
                margin: [8, 8, 8, 8],
                filename: 'JGG_ShiftCloser_' + shiftDate + '.pdf',
                image: { type: 'jpeg', quality: 0.98 },
                html2canvas: { scale: 2, useCORS: true },
                jsPDF: { unit: 'mm', format: 'a4', orientation: 'portrait' }
            };
            html2pdf().set(opt).from(document.getElementById('pdfReceiptContent')).save();
        }

        // ── PDF download is now server-side (btnDownloadPDF_Click). ─────────
        // ── The modal/html2pdf path below is kept as a fallback preview.  ──
        function DownloadShiftPDF() { openPdfModal(); }

        // ══════════════════════════════════════════════════════════════════════
        //  EXCEL  — client-side table export (instant, no server round-trip)
        //  Full styled Excel is served server-side via btnDownloadExcel.
        //  This helper exports individual tables for quick inline download.
        // ══════════════════════════════════════════════════════════════════════
        function exportTableToExcel(tableId, sheetName) {
            var tableEl = document.getElementById(tableId);
            if (!tableEl) { alert('Table not found: ' + tableId); return; }

            // Build a mini HTML workbook (Excel accepts this format)
            var html = '<html xmlns:o="urn:schemas-microsoft-com:office:office"' +
                ' xmlns:x="urn:schemas-microsoft-com:office:excel"' +
                ' xmlns="http://www.w3.org/TR/REC-html40">' +
                '<head><meta charset="UTF-8"><!--[if gte mso 9]>' +
                '<xml><x:ExcelWorkbook><x:ExcelWorksheets><x:ExcelWorksheet>' +
                '<x:Name>' + sheetName + '</x:Name>' +
                '<x:WorksheetOptions><x:DisplayGridlines/></x:WorksheetOptions>' +
                '</x:ExcelWorksheet></x:ExcelWorksheets></x:ExcelWorkbook></xml>' +
                '<![endif]-->' +
                '<style>' +
                'table { border-collapse: collapse; }' +
                'th { background: #0d1b2a; color: #f5a623; font-weight: bold; padding: 8px 12px; border: 1px solid #ccc; }' +
                'td { padding: 7px 12px; border: 1px solid #ddd; color: #1a1a1a; }' +
                'tr:nth-child(even) td { background: #f4f6f9; }' +
                '</style></head><body>' +
                '<h2 style="color:#0d1b2a;font-family:Arial">JGG Ventures — ' + sheetName + '</h2>' +
                '<p style="color:#666;font-size:12px;font-family:Arial">Date: ' + new Date().toLocaleDateString('en-IN') + '  |  ' + new Date().toLocaleTimeString('en-IN') + '</p>' +
                tableEl.outerHTML +
                '</body></html>';

            var blob = new Blob(['\uFEFF' + html], { type: 'application/vnd.ms-excel;charset=utf-8' });
            var url  = URL.createObjectURL(blob);
            var a    = document.createElement('a');
            a.href     = url;
            a.download = 'JGG_' + sheetName + '_' + new Date().toISOString().slice(0,10) + '.xls';
            document.body.appendChild(a);
            a.click();
            document.body.removeChild(a);
            URL.revokeObjectURL(url);
        }

        // ── Show message ──────────────────────────────────────────────────
        function showMessage(msg, type) {
            var msgBox = document.getElementById('<%= lblMessage.ClientID %>');
            if (msgBox) {
                msgBox.innerText = msg;
                msgBox.className = 'message-box show ' + (type || 'info');
                setTimeout(function () { msgBox.classList.remove('show'); }, 5000);
            }
        }
    </script>
</asp:Content>
