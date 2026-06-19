<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PrintInvoice.aspx.cs" Inherits="LoanManagement.PrintInvoice" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Print Invoice — BillPro POS</title>
    <style type="text/css">
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            background: #d6d6d6;
            font-family: 'Courier New', Courier, monospace;
            font-size: 12px;
            padding: 20px;
        }

        .screen-wrapper {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 14px;
        }

        /* ── Action buttons ── */
        .print-actions {
            display: flex;
            gap: 10px;
            background: #fff;
            padding: 10px 18px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,.15);
        }
        .btn {
            padding: 9px 22px;
            border: none;
            border-radius: 5px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
        .btn-primary   { background: #0056b3; color: #fff; }
        .btn-primary:hover { background: #003d82; }
        .btn-secondary { background: #6c757d; color: #fff; }
        .btn-secondary:hover { background: #545b62; }

        /* ── Thermal receipt paper ── */
        .thermal-receipt {
            width: 302px;
            background: #fff;
            padding: 10px 12px 16px;
            box-shadow: 0 4px 18px rgba(0,0,0,.28);
            font-family: 'Courier New', Courier, monospace;
            font-size: 11px;
            line-height: 1.5;
            color: #000;
        }

        /* ── Company header ── */
        .th-header {
            text-align: center;
            border-bottom: 1px dashed #000;
            padding-bottom: 7px;
            margin-bottom: 7px;
        }
        .th-logo         { max-width: 90px; max-height: 60px; display: block; margin: 0 auto 5px; }
        .th-company-name { font-size: 14px; font-weight: bold; text-transform: uppercase; letter-spacing: 1px; }
        .th-company-addr { font-size: 11px; line-height: 1.5; font-weight: bold; }

        /* ── Separators ── */
        .th-dashed { border-top: 1px dashed #000; margin: 5px 0; }
        .th-solid  { border-top: 1px solid  #000; margin: 5px 0; }
        .th-double { border-top: 3px double #000; margin: 5px 0; }

        /* ── Invoice title ── */
        .th-title { text-align: center; font-weight: bold; font-size: 13px; letter-spacing: 2px; margin: 4px 0; text-transform: uppercase; }

        /* ── Date + Bill No on same line ── */
        .th-date-bill {
            display: flex;
            justify-content: space-between;
            align-items: baseline;
            font-weight: bold;
            font-size: 11px;
            margin: 2px 0;
        }

        /* ── Generic two-column row ── */
        .th-row { display: flex; justify-content: space-between; font-size: 11px; margin: 1px 0; font-weight: bold; }

        /* ── Customer ── */
        .th-customer { font-size: 11px; margin: 3px 0 2px; }
        .th-customer-name { font-weight: bold; font-size: 12px; }

        /* ── Items table ── */
        .th-items {
            width: 100%;
            border-collapse: collapse;
            font-size: 11px;
            margin: 4px 0;
        }
        .th-items thead th {
            font-weight: bold;
            padding: 2px 1px;
            border-top:    1px dashed #000;
            border-bottom: 1px dashed #000;
        }
        .th-items .col-sno  { width:  8%; text-align: center; font-weight: bold; }
        .th-items .col-item { width: 44%; text-align: left;   font-weight: bold; }
        .th-items .col-qty  { width: 14%; text-align: center; font-weight: bold; }
        .th-items .col-price{ width: 16%; text-align: right;  font-weight: bold; }
        .th-items .col-amt  { width: 18%; text-align: right;  font-weight: bold; }

        .th-items tbody td  { padding: 2px 1px; vertical-align: top; font-weight: bold; }
        .th-items tfoot td  { padding: 2px 1px; font-size: 11px; font-weight: bold; }

        /* ── GST indent lines ── */
        .th-tax-indent {
            display: flex;
            justify-content: space-between;
            font-size: 10px;
            padding-left: 14px;
            font-weight: bold;
            margin: 0;
        }

        /* ── Grand total ── */
        .th-grand-total {
            display: flex;
            justify-content: space-between;
            font-weight: bold;
            font-size: 14px;
            padding: 3px 0;
        }

        /* ── Payment rows ── */
        .th-payment { font-size: 11px; margin: 2px 0; font-weight: bold; }

        /* ── Amount in words ── */
        .th-words {
            font-size: 10px;
            font-weight: bold;
            margin: 5px 0 3px;
            line-height: 1.5;
            border: 1px dashed #000;
            padding: 4px 5px;
        }
        .th-words-label { font-weight: bold; font-size: 10px; }
        .th-words-value { font-style: italic; }

        /* ── Footer ── */
        .th-footer { text-align: center; font-size: 10px; margin-top: 8px; line-height: 1.6; font-weight:bold;}
        .th-eooe   { text-align: right;  font-size: 10px; margin-top: 4px; }

        /* ── Combo item rows ── */
        .combo-header-row td {
            padding-top: 5px;
            padding-bottom: 1px;
        }
        .combo-parent-name {
            font-weight: bold;
            font-size: 11px;
            letter-spacing: 0.3px;
        }
        .combo-badge {
            font-size: 9px;
            font-weight: bold;
            background: #000;
            color: #fff;
            padding: 1px 3px;
            border-radius: 2px;
            letter-spacing: 0.5px;
            vertical-align: middle;
        }
        .combo-size-row td {
            font-size: 10px;
            padding: 1px 1px 1px 4px;
        }
        .combo-size-name {
            padding-left: 8px !important;
            font-style: italic;
        }
        .combo-size-sno {
            font-size: 9px;
            color: #555;
        }
        .combo-total-row td {
            font-weight: bold;
            font-size: 11px;
            padding: 2px 1px;
        }
        .combo-total-label {
            text-align: right !important;
            padding-right: 4px !important;
            font-style: italic;
        }
        .combo-total-amt {
            text-align: right;
            text-decoration: underline;
        }

        /* ── Error ── */
        .error-box {
            color: #c00;
            text-align: center;
            padding: 30px 20px;
            font-size: 13px;
            font-family: sans-serif;
        }

        /* ════ PRINT — 80 mm roll ════ */
        @media print {
            body { background: white; padding: 0; }
            .print-actions { display: none !important; }
            .screen-wrapper { display: block; }
            .thermal-receipt {
                width: 72mm;
                padding: 0 2mm 5mm;
                box-shadow: none;
                font-size: 10pt;
            }
            .th-company-name { font-size: 12pt; }
            .th-grand-total  { font-size: 11pt; }
            @page { size: 80mm auto; margin: 3mm 0; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="screen-wrapper">

            <!-- Action buttons (hidden on print) -->
            <div class="print-actions">
                <button type="button" class="btn btn-primary" onclick="window.print()">
                    &#128438; Print Invoice
                </button>
                <button type="button" class="btn btn-secondary" onclick="window.close()">
                    &#10005; Close
                </button>
            </div>

            <!-- Thermal receipt — HTML injected by code-behind -->
            <div class="thermal-receipt" id="invoiceContent" runat="server">
            </div>

        </div>
    </form>
</body>
</html>
