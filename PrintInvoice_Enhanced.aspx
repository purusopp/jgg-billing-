<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PrintInvoice_Enhanced.aspx.cs" Inherits="LoanManagement.PrintInvoice_Enhanced" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Tax Invoice</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;600;700&family=Roboto+Condensed:wght@700&display=swap" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <style type="text/css">

/* ══════════════════════════════════════════════
   RESET & BASE — BLACK & WHITE THEME
══════════════════════════════════════════════ */
*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

:root {
    --primary:      #000000;
    --primary-dk:   #000000;
    --header-bg:    #000000;
    --ink:          #000000;
    --ink-mid:      #222222;
    --ink-soft:     #444444;
    --border:       #000000;
    --border-lt:    #888888;
    --border-med:   #555555;
    --row-alt:      #f2f2f2;
    --white:        #ffffff;
    --font-main:    'Roboto', Arial, sans-serif;
    --font-cond:    'Roboto Condensed', Arial Narrow, sans-serif;
}

body {
    font-family: var(--font-main);
    background: #cccccc;
    padding: 20px 12px;
    min-height: 100vh;
    font-size: 13px;
    color: var(--ink);
}

/* ══════════════════════════════════════════════
   ACTION BAR
══════════════════════════════════════════════ */
.no-print { display: block; }
.action-bar {
    max-width: 870px;
    margin: 0 auto 16px;
    background: var(--white);
    border: 1px solid #aaa;
    border-radius: 8px;
    padding: 10px 18px;
    display: flex;
    gap: 8px;
    flex-wrap: wrap;
    align-items: center;
    justify-content: center;
    box-shadow: 0 2px 10px rgba(0,0,0,.15);
}
.btn {
    padding: 7px 16px; border: 1.5px solid #000; border-radius: 4px; font-size: 11px;
    font-family: var(--font-main); cursor: pointer; display: inline-flex;
    align-items: center; gap: 6px; font-weight: 600; text-decoration: none;
    transition: transform .15s, box-shadow .15s; letter-spacing: .3px;
    background: #fff; color: #000;
}
.btn:hover { transform: translateY(-1px); box-shadow: 0 3px 10px rgba(0,0,0,.2); background: #000; color: #fff; }
.btn:active { transform: scale(.98); }
.btn-primary   { background: #000; color: #fff; border-color: #000; }
.btn-primary:hover { background: #333; }
.btn-secondary { background: #fff; color: #000; border-color: #000; }
.btn-secondary:hover { background: #000; color: #fff; }
.btn-whatsapp  { background: #000; color: #fff; border-color: #000; }
.btn-whatsapp:hover { background: #333; }

/* ══════════════════════════════════════════════
   LOADING / ALERT
══════════════════════════════════════════════ */
.loading { display: none; text-align: center; padding: 36px; }
.loading.active { display: block; }
.spinner {
    border: 4px solid #e0e0e0; border-top: 4px solid #000;
    border-radius: 50%; width: 36px; height: 36px;
    animation: spin 1s linear infinite; margin: 0 auto 12px;
}
@keyframes spin { to { transform: rotate(360deg); } }
.alert {
    padding: 10px 16px; margin-bottom: 12px; border-radius: 4px;
    display: flex; align-items: center; gap: 8px; font-weight: 500;
    max-width: 870px; margin-left: auto; margin-right: auto;
    border: 1px solid #000;
}
.alert-success { background: #f0f0f0; color: #000; }
.alert-error   { background: #e0e0e0; color: #000; }

/* ══════════════════════════════════════════════
   INVOICE CONTAINER
══════════════════════════════════════════════ */
.print-container {
    max-width: 870px; margin: 0 auto 24px;
    background: var(--white);
    border: 2px solid #000;
    border-radius: 0; overflow: hidden;
    box-shadow: 0 4px 22px rgba(0,0,0,.25);
}
.invoice-wrap {
    width: 100%; font-size: 13px; line-height: 1.5;
    color: var(--ink); background: var(--white);
}

/* ══════════════════════════════════════════════
   TOP PAGE BAR
══════════════════════════════════════════════ */
.inv-pagebar {
    display: flex; justify-content: space-between; align-items: center;
    padding: 4px 12px; border-bottom: 2px solid #000;
    font-size: 9.5px; font-weight: 500; color: #000;
    background: #f5f5f5;
}
.inv-pagebar .pb-center {
    font-family: var(--font-cond); font-size: 15px; font-weight: 700;
   letter-spacing: .5px; line-height: 1.2; text-transform: uppercase; color: #000;
    flex: 5; text-align: center; margin-bottom: 3px;
}
.inv-pagebar .pb-right { font-size: 9.5px; font-weight: 700; color: #000; min-width: 120px; text-align: right; }

/* ══════════════════════════════════════════════
   COMPANY HEADER  (Logo | Center Info | Right Image)
══════════════════════════════════════════════ */
.inv-comp-header {
    display: flex; align-items: stretch; padding: 0;
    border-bottom: 2px solid #000; gap: 0;
}

/* LEFT: Logo box */
.inv-comp-logo-box {
    flex-shrink: 0; width: 110px; min-height: 90px;
    border-right: 1.5px solid #000;
    display: flex; align-items: center; justify-content: center;
    background: #fff; overflow: hidden; padding: 6px;
}
.inv-comp-logo-box img {
    width: 100%; height: 100%; object-fit: contain; display: block;
}
.inv-comp-logo-placeholder {
    font-size: 8px; color: #888; text-align: center; line-height: 1.4; padding: 4px;
}

/* CENTER: company info */
.inv-comp-center {
    flex: 1; text-align: center; padding: 10px 14px;
    display: flex; flex-direction: column; justify-content: center;
}
.inv-comp-name {
    font-family: var(--font-cond); font-size: 22px; font-weight: 700;
    color: #000; letter-spacing: .5px; line-height: 1.2; margin-bottom: 3px;
    text-transform: uppercase;
}
.inv-comp-addr   { font-size: 11.5px; color: #222; margin-bottom: 2px; }
.inv-comp-contact { font-size: 11.5px; color: #222; margin-bottom: 2px; }
.inv-comp-gstin  { font-size: 11.5px; color: #000; font-weight: 700; }

/* RIGHT: decorative image box — REMOVED */

/* ══════════════════════════════════════════════
   INVOICE META BLOCK
══════════════════════════════════════════════ */
.inv-meta-block {
    border-bottom: 1.5px solid #000;
    padding: 7px 14px; font-size: 11.5px;
    display: grid; grid-template-columns: 1fr 1fr; gap: 2px 20px;
    background: #fafafa;
}
.inv-meta-block .mb-row { display: flex; gap: 6px; padding: 1px 0; }
.inv-meta-block .mb-label { font-weight: 700; color: #000; min-width: 130px; flex-shrink: 0; font-size: 11.5px; }
.inv-meta-block .mb-val   { color: #222; font-size: 11.5px; }

/* ══════════════════════════════════════════════
   BILLING (full-width)
══════════════════════════════════════════════ */
.inv-bill-ship-row {
    display: grid; grid-template-columns: 1fr;
    border-bottom: 1.5px solid #000;
}
.inv-bill-col { padding: 8px 14px; font-size: 11.5px; }
.inv-bill-col-full { width: 100%; }
.inv-bill-col .bsc-head {
    font-weight: 700; font-size: 12px; color: #000;
    margin-bottom: 4px; border-bottom: 1px solid #888;
    padding-bottom: 3px; text-transform: uppercase; letter-spacing: .5px;
}
.inv-bill-col .bsc-name { font-weight: 700; font-size: 12.5px; color: #000; margin-bottom: 2px; }
.inv-bill-col .bsc-addr { font-size: 11.5px; color: #333; margin-top: 2px; }
.inv-bill-col .bsc-meta { font-size: 11px; color: #444; }

/* ══════════════════════════════════════════════
   SALESMAN / ITEMS BAND
══════════════════════════════════════════════ */
.inv-salesman-band {
    border-bottom: 1.5px solid #000; padding: 5px 14px;
    display: flex; flex-wrap: wrap; gap: 12px; font-size: 11px;
    background: #f5f5f5;
}
.inv-salesman-band .sb-item { display: flex; gap: 4px; }
.inv-salesman-band .sb-label { font-weight: 700; color: #000; }
.inv-salesman-band .sb-val   { color: #222; }

/* ══════════════════════════════════════════════
   ITEMS TABLE
══════════════════════════════════════════════ */
.inv-items-table {
    width: 100%; border-collapse: collapse;
    font-size: 12px; border-bottom: 1.5px solid #000;
}
.inv-items-table th {
    background: #111; color: #fff;
    padding: 6px 7px; font-weight: 700; font-size: 11.5px;
    border: 1px solid #000; text-align: center;
}
.inv-items-table td {
    padding: 5px 7px; border: 0.5px solid #999;
    vertical-align: top; text-align: center; color: #000; font-size: 11.5px;
}
.inv-items-table tbody tr:nth-child(even) { background: #f7f7f7; }
.inv-items-table tbody tr:hover { background: #eee; }
.inv-items-table .txt-left  { text-align: left; }
.inv-items-table .txt-right { text-align: right; }
.inv-items-table tfoot td {
    border-top: 1.5px solid #000; font-weight: 700; font-size: 12px;
}
.inv-items-table .grand-row td {
    background: #111; color: #fff; font-weight: 700; font-size: 12px;
}
.inv-items-table .disc-row td { color: #000; }
.inv-items-table .disc-row-ft td { color: #000; font-weight: 600; }

/* ══════════════════════════════════════════════
   AMOUNT IN WORDS + TOTALS
══════════════════════════════════════════════ */
.inv-summary-row {
    display: grid; grid-template-columns: 1fr auto;
    border-bottom: 1.5px solid #000;
}
.inv-words-col {
    padding: 8px 14px; border-right: 1.5px solid #000;
    font-size: 11.5px;
}
.inv-words-label {
    font-weight: 700; color: #000; margin-bottom: 2px;
    font-size: 11px; text-transform: uppercase; letter-spacing: .3px;
}
.inv-words-text {
    font-style: italic; font-size: 12px; font-weight: 700; color: #000;
    text-transform: uppercase; line-height: 1.5;
}
.inv-pay-info {
    margin-top: 6px; font-size: 9px; color: #333; line-height: 1.6;
    border-top: 1px dashed #999; padding-top: 4px;
}
.inv-totals-col { width: 280px; }
.inv-totals-table {
    width: 100%; border-collapse: collapse; font-size: 11.5px;
}
.inv-totals-table td {
    padding: 4px 10px; border: 0.5px solid #ccc; color: #000;
}
.inv-totals-table td:last-child { text-align: right; font-weight: 600; min-width: 80px; }
.inv-totals-table .grand-row td {
    background: #111; color: #fff; font-weight: 700; font-size: 13px;
    border-color: #000;
}
.inv-totals-table .disc-row td { color: #000; }

/* ══════════════════════════════════════════════
   PAYMENT STATUS BAND
══════════════════════════════════════════════ */
.inv-payment-band {
    padding: 5px 14px; font-size: 12px; font-weight: 700;
    display: flex; align-items: center; gap: 8px;
    border-bottom: 1.5px solid #000;
    border-top: 1px solid #ccc;
    background: #f0f0f0; color: #000;
}
.inv-payment-band.unpaid { background: #e8e8e8; color: #000; }

/* ══════════════════════════════════════════════
   3-COL FOOTER  (Terms | QR | Sig)
══════════════════════════════════════════════ */
.inv-footer-area {
    display: grid; grid-template-columns: 1fr 1fr 1fr;
    border-bottom: 1.5px solid #000; min-height: 100px;
}
.inv-footer-col { border-right: 1px solid #888; }
.inv-footer-col:last-child { border-right: none; }
.inv-footer-col .fc-head {
    background: #111; color: #fff;
    padding: 5px 8px; font-weight: 700; font-size: 11px;
    text-transform: uppercase; letter-spacing: .5px; 
} 
.inv-footer-col .fc-body {
    padding: 6px 8px; font-size: 10.5px; color: #222; line-height: 1.6;
}
.inv-footer-col .fc-body ol { padding-left: 14px; }
.inv-footer-col .fc-body li { margin-bottom: 2px; }
.inv-footer-col .fc-body .terms-intro { font-weight: 700; margin-bottom: 4px; font-size: 9px; }

/* QR */
.fc-qr-body {
    padding: 6px 8px; display: flex; flex-direction: column;
    align-items: center; justify-content: center; min-height: 80px;
}
.qr-frame {
    border: 1px solid #888; padding: 4px; border-radius: 2px;
    cursor: pointer; position: relative; display: inline-block;
}
.qr-frame img { display: block; filter: grayscale(100%); }
.qr-hover {
    position: absolute; inset: 0; background: rgba(0,0,0,.6); color: #fff;
    display: none; align-items: center; justify-content: center;
    font-size: 9px; font-weight: 700; border-radius: 2px;
}
.qr-frame:hover .qr-hover { display: flex; }

/* Signature */
.fc-sig-body {
    padding: 6px 8px; display: flex; flex-direction: column;
    justify-content: space-between; min-height: 80px;
}
.fc-sig-for { font-weight: 700; font-size: 15px; color: #000; margin-bottom: 10px; text-align:center; }
.fc-sig-line {
     font-size: 10px; font-weight: 600; color: #000; text-align: center;margin-bottom: -60px  ;
}

/* ══════════════════════════════════════════════
   NOTES ROW
══════════════════════════════════════════════ */
.inv-notes-row {
    display: grid; grid-template-columns: 1fr;
    border-bottom: 1.5px solid #000;
}
.inv-notes-col { padding: 5px 14px; font-size: 11px; color: #333; }
.inv-notes-col .col-head {
    font-weight: 700; font-size: 11px; color: #000; text-transform: uppercase;
    margin-bottom: 2px; letter-spacing: .3px;
}
.inv-notes-col .col-body { font-style: italic; }

/* ══════════════════════════════════════════════
   BOTTOM BAR
══════════════════════════════════════════════ */
.inv-bottom-bar {
    display: flex; justify-content: space-between; align-items: center;
    padding: 4px 12px; background: #111; color: #fff;
    font-size: 9px; font-weight: 500;
}
.inv-bottom-bar .bb-center { font-weight: 700; }

/* ══════════════════════════════════════════════
   QR MODAL
══════════════════════════════════════════════ */
.qr-modal-overlay {
    display: none; position: fixed; inset: 0;
    background: rgba(0,0,0,.65); z-index: 9999;
    align-items: center; justify-content: center;
}
.qr-modal-overlay.open { display: flex; }
.qr-modal {
    background: #fff; border-radius: 4px; width: 300px;
    box-shadow: 0 8px 40px rgba(0,0,0,.4); overflow: hidden;
    border: 2px solid #000;
}
.qr-modal-header {
    background: #111; color: #fff; padding: 11px 16px;
    display: flex; justify-content: space-between; align-items: center;
    font-size: 11px; font-weight: 700;
}
.qr-modal-close { background: none; border: none; color: #fff; font-size: 16px; cursor: pointer; opacity: .8; }
.qr-modal-close:hover { opacity: 1; }
.qr-modal-body { padding: 14px 16px; }
.modal-inv-num {
    font-size: 18px; font-weight: 700; color: #000; text-align: center;
    border-bottom: 1px dashed #999; padding-bottom: 8px; margin-bottom: 8px;
}
.modal-company { text-align: center; font-size: 9px; color: #555; margin-bottom: 10px; }
.modal-row {
    display: flex; justify-content: space-between;
    font-size: 9.5px; padding: 3px 0; border-bottom: 0.5px solid #eee;
}
.modal-row .ml { color: #555; }
.modal-row .mr { font-weight: 600; color: #000; }
.modal-grand {
    background: #f0f0f0; border: 1px solid #999; border-radius: 3px;
    padding: 9px 12px; margin-top: 10px;
    display: flex; justify-content: space-between; align-items: center;
}
.modal-grand .gl { font-size: 10px; font-weight: 700; color: #000; }
.modal-grand .gr { font-size: 16px; font-weight: 700; color: #000; }
.modal-status { text-align: center; margin-top: 8px; font-size: 9px; color: #555; }
.badge { display: inline-block; padding: 2px 8px; border-radius: 10px; font-size: 8.5px; font-weight: 700; }
.badge-green { background: #eee; color: #000; border: 1px solid #000; }
.badge-amber { background: #ddd; color: #000; border: 1px solid #000; }
.badge-navy  { background: #000; color: #fff; }

/* ══════════════════════════════════════════════
   PRINT STYLES
══════════════════════════════════════════════ */
@media print {
    body { background: white; padding: 0; margin: 0; }
    .no-print, .action-bar { display: none !important; }
    .print-container { box-shadow: none; width: 100%; margin: 0; border: 1.5px solid #000; border-radius: 0; }
    .qr-modal-overlay { display: none !important; }
    @page { size: A4 portrait; margin: 6mm 8mm; }
}

/* ══════════════════════════════════════════════
   RESPONSIVE
══════════════════════════════════════════════ */
@media screen and (max-width: 720px) {
    .print-container { width: 100%; }
    .inv-bill-ship-row { grid-template-columns: 1fr; }
    .inv-bill-col { border-right: none; }
    .inv-summary-row { grid-template-columns: 1fr; }
    .inv-totals-col  { width: 100%; }
    .inv-footer-area { grid-template-columns: 1fr 1fr; }
    .inv-notes-row   { grid-template-columns: 1fr; }
}


/* ══════════════════════════════════════════════
   WATERMARK
══════════════════════════════════════════════ */
.invoice-wrap {
    position: relative;
}
.inv-watermark {
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%) rotate(-35deg);
    width: 70%;
    max-width: 520px;
    pointer-events: none;
    z-index: 0;
    opacity: 0.08;
    display: flex;
    align-items: center;
    justify-content: center;
}
.inv-watermark img {
    width: 100%;
    height: auto;
    display: block;
    filter: grayscale(100%);
}
.invoice-wrap > *:not(.inv-watermark) {
    position: relative;
    z-index: 1;
}
@media print {
    .inv-watermark {
        opacity: 0.07;
        -webkit-print-color-adjust: exact;
        print-color-adjust: exact;
    }
}

    </style>
</head>
<body>
    <form id="form1" runat="server">

        <!-- ACTION BAR — single print button only -->
        <div class="action-bar no-print">
            <button type="button" class="btn btn-primary" onclick="window.print()">
                <i class="fas fa-print"></i> Print Invoice
            </button>
            <button type="button" class="btn btn-secondary" onclick="window.history.back()">
                <i class="fas fa-arrow-left"></i> Back
            </button>
        </div>

        <!-- LOADING -->
        <div class="loading" id="loadingDiv">
            <div class="spinner"></div>
            <p style="color:#444;font-family:'Roboto',Arial,sans-serif;font-size:12px">Processing&hellip;</p>
        </div>

        <!-- ALERTS -->
        <div id="alertDiv"></div>

        <!-- INVOICE CONTAINER -->
        <div class="print-container">
            <div class="invoice-wrap" id="invoiceContent" runat="server">
                <!-- Watermark and all content injected from code-behind via GetWatermarkHtml() -->
            </div>
        </div>

        <!-- QR MODAL -->
        <div class="qr-modal-overlay" id="qrModal">
            <div class="qr-modal">
                <div class="qr-modal-header">
                    <span>&#128269;&nbsp; Invoice Summary</span>
                    <button class="qr-modal-close" onclick="closeQrModal()">&#10005;</button>
                </div>
                <div class="qr-modal-body" id="qrModalBody"></div>
            </div>
        </div>

    </form>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js"></script>

    <script type="text/javascript">

        function showLoading() { document.getElementById('loadingDiv').classList.add('active'); }
        function hideLoading() { document.getElementById('loadingDiv').classList.remove('active'); }
        function showAlert(message, type) {
            var d = document.getElementById('alertDiv');
            var icon = type === 'success' ? 'check-circle' : 'exclamation-circle';
            d.innerHTML = '<div class="alert alert-' + type + '"><i class="fas fa-' + icon + '"></i> ' + message + '</div>';
            setTimeout(function () { d.innerHTML = ''; }, 5000);
        }

        function sendWhatsApp() {
            showLoading();
            fetch('<%= ResolveUrl("~/PrintInvoice_Enhanced.aspx/SendWhatsApp") %>', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ invoiceId: <%= InvoiceId %> })
            })
                .then(function (r) { return r.json(); })
                .then(function (d) {
                    hideLoading();
                    if (d.success && d.whatsappUrl) window.open(d.whatsappUrl, '_blank');
                    else showAlert('WhatsApp Error: ' + d.message, 'error');
                })
                .catch(function (e) { hideLoading(); showAlert('Error: ' + e, 'error'); });
        }

        function generateQR(containerId, text, size) {
            var el = document.getElementById(containerId);
            if (!el) return;
            try {
                new QRCode(el, {
                    text: text, width: size, height: size,
                    colorDark: '#000000', colorLight: '#ffffff',
                    correctLevel: QRCode.CorrectLevel.M
                });
            } catch (e) { console.warn('QR generation failed:', e); }
        }

        function openQrModal() { document.getElementById('qrModal').classList.add('open'); }
        function closeQrModal() { document.getElementById('qrModal').classList.remove('open'); }
        document.getElementById('qrModal').addEventListener('click', function (e) {
            if (e.target === this) closeQrModal();
        });

        window.addEventListener('load', function () {
            if (typeof window.invQrData !== 'undefined')
                generateQR('eInvoiceQrContainer', JSON.stringify(window.invQrData), 80);

            if (typeof window.invModalData !== 'undefined') {
                var d = window.invModalData;
                document.getElementById('qrModalBody').innerHTML =
                    '<div class="modal-inv-num">' + d.invNum + '</div>' +
                    '<div class="modal-company">' + d.company + '</div>' +
                    '<div class="modal-row"><span class="ml">Invoice Date</span><span class="mr">' + d.invDate + '</span></div>' +
                    '<div class="modal-row"><span class="ml">Due Date</span><span class="mr">' + d.dueDate + '</span></div>' +
                    '<div class="modal-row"><span class="ml">Customer</span><span class="mr">' + d.customer + '</span></div>' +
                    '<div class="modal-row"><span class="ml">Items</span><span class="mr">' + d.itemCount + ' item(s)</span></div>' +
                    '<div class="modal-row"><span class="ml">Taxable Value</span><span class="mr">&#8377;' + d.taxable + '</span></div>' +
                    '<div class="modal-row"><span class="ml">GST Amount</span><span class="mr">&#8377;' + d.gst + '</span></div>' +
                    '<div class="modal-grand"><span class="gl">Grand Total</span><span class="gr">&#8377;' + d.grandTotal + '</span></div>' +
                    '<div class="modal-status">Payment Status: ' +
                    (d.balance <= 0
                        ? '<span class="badge badge-green">&#10003; Paid</span>'
                        : d.received > 0
                            ? '<span class="badge badge-amber">Partial &mdash; &#8377;' + d.balance + ' due</span>'
                            : '<span class="badge badge-navy">Unpaid</span>') +
                    '</div>';
            }
        });

    </script>
</body>
</html>
