<%@ Page Title="Print Sales Return" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PrintSalesReturn.aspx.cs" Inherits="Operations.PrintSalesReturn" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<style>
@import url('https://fonts.googleapis.com/css2?family=Noto+Sans:wght@400;600;700&display=swap');

:root {
    --ink: #1a1a2e;
    --accent: #1a3a6b;
    --light-blue: #e8f0fb;
    --border: #b0bec5;
    --row-alt: #f4f7fc;
    --green: #1b6b3a;
    --red: #b71c1c;
    --gold: #c8860a;
}

* { box-sizing: border-box; margin: 0; padding: 0; }

body, .invoice-wrap {
    font-family: 'Noto Sans', Arial, sans-serif;
    font-size: 11px;
    color: var(--ink);
    background: #dde3ec;
}

/* ── Action Buttons ── */
.no-print {
    display: flex;
    justify-content: center;
    gap: 12px;
    padding: 16px 0 10px;
}
.btn-action {
    padding: 9px 28px;
    border: none;
    border-radius: 5px;
    font-size: 13px;
    font-weight: 700;
    cursor: pointer;
    letter-spacing: .5px;
    transition: opacity .2s;
}
.btn-action:hover { opacity: .85; }
.btn-print  { background: var(--accent); color: #fff; }
.btn-back   { background: #607d8b;      color: #fff; }

/* ── Invoice Card ── */
.invoice-wrap {
    width: 210mm;
    margin: 0 auto 30px;
    background: #fff;
    border: 1px solid var(--border);
    box-shadow: 0 6px 30px rgba(0,0,0,.18);
}

/* ── TOP HEADER BAND ── */
.inv-top-bar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 5px 14px;
    background: var(--accent);
    color: #fff;
    font-size: 10px;
    font-weight: 600;
    letter-spacing: .6px;
}
.inv-top-bar .doc-type { font-size: 13px; font-weight: 700; letter-spacing: 2px; }

/* ── COMPANY HEADER ── */
.inv-company-row {
    display: flex;
    align-items: center;
    gap: 14px;
    padding: 10px 14px 8px;
    border-bottom: 2px solid var(--accent);
}
.inv-logo {
    width: 56px; height: 56px;
    object-fit: contain;
    border: 1px solid var(--border);
    border-radius: 4px;
    background: #f0f4ff;
    padding: 4px;
}
.inv-company-name {
    font-size: 18px;
    font-weight: 700;
    color: var(--accent);
    line-height: 1.1;
    text-transform: uppercase;
    letter-spacing: 1px;
}
.inv-company-sub {
    font-size: 9.5px;
    color: #555;
    margin-top: 2px;
}
.inv-gstin-badge {
    margin-left: auto;
    background: var(--light-blue);
    border: 1px solid var(--accent);
    border-radius: 3px;
    padding: 4px 10px;
    font-size: 9px;
    font-weight: 700;
    color: var(--accent);
    white-space: nowrap;
    align-self: flex-start;
    margin-top: 4px;
}

/* ── BILL / SHIP / INV META ── */
.inv-info-band {
    display: grid;
    grid-template-columns: 1fr 1fr;
    border-bottom: 1px solid var(--border);
}
.inv-info-block {
    padding: 7px 14px;
    border-right: 1px solid var(--border);
}
.inv-info-block:last-child { border-right: none; }
.inv-block-title {
    font-size: 9px;
    font-weight: 700;
    color: #fff;
    background: var(--accent);
    display: inline-block;
    padding: 1px 7px;
    border-radius: 2px;
    margin-bottom: 5px;
    letter-spacing: .5px;
}
.inv-info-row {
    display: flex;
    gap: 4px;
    margin-bottom: 2px;
    font-size: 10px;
    line-height: 1.45;
}
.inv-info-row .lbl { font-weight: 600; color: #444; white-space: nowrap; }
.inv-info-row .val { color: var(--ink); }

/* Return note badge */
.return-badge {
    display: inline-block;
    background: #fff3cd;
    border: 1px solid var(--gold);
    color: var(--gold);
    font-size: 9px;
    font-weight: 700;
    padding: 2px 8px;
    border-radius: 20px;
    margin-bottom: 5px;
    letter-spacing: .5px;
}

/* ── ITEMS TABLE ── */
.items-section { padding: 0; }
.inv-table {
    width: 100%;
    border-collapse: collapse;
    font-size: 10px;
}
.inv-table thead tr {
    background: var(--accent);
    color: #fff;
}
.inv-table th {
    padding: 6px 5px;
    font-weight: 700;
    border: 1px solid #2a4d8a;
    text-align: center;
    white-space: nowrap;
    font-size: 9.5px;
    letter-spacing: .3px;
}
.inv-table td {
    padding: 5px 5px;
    border: 1px solid var(--border);
    vertical-align: middle;
}
.inv-table tbody tr:nth-child(even) { background: var(--row-alt); }
.inv-table tbody tr:hover { background: #dde8fa; }

.col-sr    { width: 28px; text-align: center; }
.col-desc  { width: auto; }
.col-hsn   { width: 52px; text-align: center; }
.col-qty   { width: 46px; text-align: center; }
.col-rqty  { width: 46px; text-align: center; }
.col-uom   { width: 38px; text-align: center; }
.col-price { width: 62px; text-align: right; }
.col-disc  { width: 46px; text-align: center; }
.col-tax   { width: 38px; text-align: center; }
.col-taxamt{ width: 56px; text-align: right; }
.col-total { width: 68px; text-align: right; font-weight: 600; }

.inv-table tfoot tr {
    background: #e8f0fb;
    font-weight: 700;
}
.inv-table tfoot td { padding: 6px 5px; border: 1px solid var(--border); }

/* ── SUMMARY + SIGNATURE BAND ── */
.inv-bottom-band {
    display: grid;
    grid-template-columns: 1fr 220px;
    border-top: 2px solid var(--accent);
}
.inv-words-terms {
    padding: 8px 14px;
    border-right: 1px solid var(--border);
}
.inv-summary {
    padding: 6px 10px;
}

.words-label { font-size: 9px; font-weight: 700; color: var(--accent); margin-bottom: 2px; }
.words-text  { font-size: 10px; font-weight: 600; color: var(--ink); font-style: italic; }

.terms-title { font-size: 9px; font-weight: 700; color: var(--red); margin: 8px 0 3px; }
.terms-list  { padding-left: 14px; }
.terms-list li { font-size: 9px; color: #555; margin-bottom: 2px; line-height: 1.4; }

/* Summary table */
.sum-table { width: 100%; border-collapse: collapse; font-size: 10px; }
.sum-table tr td { padding: 3px 6px; border-bottom: 1px solid #dde3ec; }
.sum-table tr td:last-child { text-align: right; font-weight: 600; }
.sum-table tr.sum-total td {
    background: var(--accent);
    color: #fff;
    font-weight: 700;
    font-size: 11px;
    padding: 5px 6px;
    border: none;
}
.sum-label-col { color: #555; font-weight: 600; white-space: nowrap; }

/* Signature */
.inv-signature-row {
    display: flex;
    justify-content: space-between;
    align-items: flex-end;
    padding: 8px 14px 10px;
    border-top: 1px solid var(--border);
    margin-top: 2px;
}
.sig-block { text-align: center; }
.sig-line {
    width: 120px;
    border-bottom: 1.5px solid var(--ink);
    margin: 20px auto 3px;
}
.sig-label { font-size: 9px; color: #555; font-weight: 600; }

/* ── FOOTER ── */
.inv-footer {
    text-align: center;
    padding: 6px 14px 8px;
    background: var(--accent);
    color: #c8d8f5;
    font-size: 9.5px;
    font-weight: 600;
    letter-spacing: .5px;
    border-top: 2px solid #0d2654;
}

/* ── PRINT ── */
@media print {
    body, .invoice-wrap { background: #fff; }
    .no-print { display: none !important; }
    .invoice-wrap {
        box-shadow: none;
        border: none;
        width: 210mm;
        margin: 0;
    }
    @page { size: A4; margin: 8mm 6mm; }
}
</style>

<!-- Action Buttons -->
<div class="no-print">
    <button class="btn-action btn-print" onclick="window.print()">🖨️ Print Return Note</button>
    <button class="btn-action btn-back"  onclick="window.history.back()">← Go Back</button>
</div>

<div class="invoice-wrap">

    <!-- TOP BAR -->
    <div class="inv-top-bar">
        <span>TAX INVOICE — SALES RETURN NOTE</span>
        <span class="doc-type">ORIGINAL / DUPLICATE</span>
    </div>

    <!-- COMPANY HEADER -->
    <div class="inv-company-row">
        <img src="logo.jpeg" alt="Company Logo" class="inv-logo" />
        <div>
            <div class="inv-company-name">
                <asp:Label ID="lblCompanyName" runat="server" Text="YOUR COMPANY NAME"></asp:Label>
            </div>
            <div class="inv-company-sub">
                <asp:Label ID="lblCompanyAddress" runat="server" Text="Address Line 1, City, State - Pincode"></asp:Label><br />
                Contact: <asp:Label ID="lblCompanyPhone" runat="server" Text="+91-XXXXXXXXXX"></asp:Label>
                &nbsp;|&nbsp; Email: <asp:Label ID="lblCompanyEmail" runat="server" Text="email@company.com"></asp:Label>
            </div>
        </div>
        <div class="inv-gstin-badge">
            GSTIN : <asp:Label ID="lblCompanyGSTIN" runat="server" Text="XXXXXXXXXXXX"></asp:Label>
        </div>
    </div>

    <!-- BILL TO / RETURN META -->
    <div class="inv-info-band">
        <!-- LEFT: Bill To -->
        <div class="inv-info-block">
            <span class="return-badge">⟳ SALES RETURN</span>
            <div class="inv-block-title">CUSTOMER DETAILS</div>
            <div class="inv-info-row"><span class="lbl">Name&nbsp;&nbsp;&nbsp;:</span><span class="val"><asp:Label ID="lblCustomerName" runat="server"></asp:Label></span></div>
            <div class="inv-info-row"><span class="lbl">Address&nbsp;:</span><span class="val"><asp:Label ID="lblCustomerAddress" runat="server"></asp:Label></span></div>
            <div class="inv-info-row"><span class="lbl">State&nbsp;&nbsp;&nbsp;:</span><span class="val"><asp:Label ID="lblCustomerState" runat="server"></asp:Label></span></div>
            <div class="inv-info-row"><span class="lbl">GSTIN&nbsp;&nbsp;&nbsp;:</span><span class="val"><asp:Label ID="lblCustomerGSTIN" runat="server" Text="—"></asp:Label></span></div>
            <div class="inv-info-row"><span class="lbl">Phone&nbsp;&nbsp;&nbsp;:</span><span class="val"><asp:Label ID="lblCustomerPhone" runat="server" Text="—"></asp:Label></span></div>
        </div>

        <!-- RIGHT: Return + Invoice Meta -->
        <div class="inv-info-block">
            <div class="inv-block-title">RETURN &amp; INVOICE DETAILS</div>
            <div class="inv-info-row"><span class="lbl">Return No.&nbsp;&nbsp;&nbsp;&nbsp;:</span><span class="val"><strong><asp:Label ID="lblReturnID" runat="server"></asp:Label></strong></span></div>
            <div class="inv-info-row"><span class="lbl">Return Date&nbsp;&nbsp;&nbsp;:</span><span class="val"><asp:Label ID="lblReturnDate" runat="server"></asp:Label></span></div>
            <div class="inv-info-row"><span class="lbl">Return Time&nbsp;&nbsp;&nbsp;:</span><span class="val"><asp:Label ID="lblReturnTime" runat="server"></asp:Label></span></div>
            <div class="inv-info-row"><span class="lbl">Orig. Invoice&nbsp;&nbsp;:</span><span class="val"><asp:Label ID="lblInvoiceNumber" runat="server"></asp:Label></span></div>
            <div class="inv-info-row"><span class="lbl">Invoice Date&nbsp;&nbsp;:</span><span class="val"><asp:Label ID="lblInvoiceDate" runat="server"></asp:Label></span></div>
            <div class="inv-info-row"><span class="lbl">Return Reason&nbsp;:</span><span class="val"><asp:Label ID="lblReturnReason" runat="server" Text="—"></asp:Label></span></div>
        </div>
    </div>

    <!-- ITEMS TABLE -->
    <div class="items-section">
        <table class="inv-table">
            <thead>
                <tr>
                    <th class="col-sr">Sr</th>
                    <th class="col-desc">Goods &amp; Service Description</th>
                    <th class="col-hsn">HSN</th>
                    <th class="col-qty">Sale<br/>Qty</th>
                    <th class="col-rqty">Ret.<br/>Qty</th>
                    <th class="col-uom">UOM</th>
                    <th class="col-price">Rate</th>
                    <th class="col-disc">Disc<br/>%</th>
                    <th class="col-tax">GST<br/>%</th>
                    <th class="col-taxamt">Tax<br/>Amt</th>
                    <th class="col-total">Total</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptReturnItems" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td class="col-sr"><%# Container.ItemIndex + 1 %></td>
                            <td class="col-desc"><%# Eval("ItemName") %></td>
                            <td class="col-hsn"><%# Eval("HSNCode") %></td>
                            <td class="col-qty"><%# Eval("SalesQty") %></td>
                            <td class="col-rqty"><strong><%# Eval("ReturnQty") %></strong></td>
                            <td class="col-uom"><%# Eval("UOM") %></td>
                            <td class="col-price"><%# Eval("Price", "₹{0:N2}") %></td>
                            <td class="col-disc"><%# Eval("DiscountPercent", "{0:N1}") %>%</td>
                            <td class="col-tax"><%# Eval("GSTPercent", "{0:N0}") %>%</td>
                            <td class="col-taxamt"><%# Eval("TaxAmount", "₹{0:N2}") %></td>
                            <td class="col-total">₹<%# Eval("TotalAmount", "{0:N2}") %></td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
            <tfoot>
                <tr>
                    <td colspan="3" style="text-align:center;font-weight:700;">Sub-Total</td>
                    <td class="col-qty" style="text-align:center;"><asp:Label ID="lblTotalSaleQty" runat="server"></asp:Label></td>
                    <td class="col-rqty" style="text-align:center;font-weight:700;"><asp:Label ID="lblTotalReturnQty" runat="server"></asp:Label></td>
                    <td colspan="4"></td>
                    <td class="col-taxamt">₹<asp:Label ID="lblTotalTaxAmount" runat="server"></asp:Label></td>
                    <td class="col-total">₹<asp:Label ID="lblPrintSubtotal" runat="server"></asp:Label></td>
                </tr>
            </tfoot>
        </table>
    </div>

    <!-- BOTTOM BAND -->
    <div class="inv-bottom-band">

        <!-- LEFT: Amount in Words + Terms -->
        <div class="inv-words-terms">
            <div class="words-label">RETURN AMOUNT IN WORDS</div>
            <div class="words-text"><asp:Label ID="lblPrintAmountInWords" runat="server"></asp:Label></div>

            <div class="terms-title">TERMS &amp; CONDITIONS</div>
            <ul class="terms-list">
                <li>Items must be returned in original, undamaged condition.</li>
                <li>Returns accepted within 7 days of original purchase only.</li>
                <li>Refund will be credited to the original payment method.</li>
                <li>This document is computer-generated and valid without signature.</li>
            </ul>

            <!-- Signature row -->
            <div class="inv-signature-row" style="padding:0;margin-top:10px;">
                <div class="sig-block">
                    <div class="sig-line"></div>
                    <div class="sig-label">Customer Signature</div>
                </div>
                <div class="sig-block">
                    <div class="sig-line"></div>
                    <div class="sig-label">Authorized Signatory</div>
                </div>
            </div>
        </div>

        <!-- RIGHT: Summary -->
        <div class="inv-summary">
            <table class="sum-table">
                <tr><td class="sum-label-col">Sub-Total</td><td>₹<asp:Label ID="lblSumSubtotal" runat="server"></asp:Label></td></tr>
                <tr><td class="sum-label-col">Total Discount</td><td>- ₹<asp:Label ID="lblPrintDiscount" runat="server"></asp:Label></td></tr>
                <tr><td class="sum-label-col">Taxable Amount</td><td>₹<asp:Label ID="lblTaxableAmount" runat="server"></asp:Label></td></tr>
                <tr><td class="sum-label-col">CGST Amt</td><td>₹<asp:Label ID="lblCGSTAmount" runat="server"></asp:Label></td></tr>
                <tr><td class="sum-label-col">SGST Amt</td><td>₹<asp:Label ID="lblSGSTAmount" runat="server"></asp:Label></td></tr>
                <tr><td class="sum-label-col">IGST Amt</td><td>₹<asp:Label ID="lblIGSTAmount" runat="server" Text="—"></asp:Label></td></tr>
                <tr><td class="sum-label-col">Round Off</td><td>₹<asp:Label ID="lblRoundOff" runat="server" Text="0.00"></asp:Label></td></tr>
                <tr class="sum-total">
                    <td>TOTAL RETURN</td>
                    <td>₹<asp:Label ID="lblPrintTotal" runat="server"></asp:Label></td>
                </tr>
            </table>
        </div>
    </div>

    <!-- FOOTER -->
    <div class="inv-footer">
        Thank You For Your Business &nbsp;|&nbsp; This is a system-generated Sales Return Note
    </div>

</div>

<div class="no-print" style="margin-bottom:30px;"></div>

<style>
@media print {
    .no-print { display: none !important; }
}
</style>
</asp:Content>
