<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="InvoiceDetail.aspx.cs" Inherits="LoanManagement.InvoiceDetail"
  MasterPageFile="~/Site.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

  <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

  <div class="inv-wrapper">

    <!-- TOP BAR -->
    <div class="inv-topbar">
      <div class="inv-topbar-left">
        <div class="inv-brand-icon">
          <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2">
            <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
            <polyline points="14 2 14 8 20 8"/>
            <line x1="16" y1="13" x2="8" y2="13"/>
            <line x1="16" y1="17" x2="8" y2="17"/>
          </svg>
        </div>
        <div>
          <div class="inv-title">Invoice Detail</div>
          <div class="inv-subtitle">
            <asp:Label ID="lblPageSubtitle" runat="server" Text="Loading..."></asp:Label>
          </div>
        </div>
      </div>
      <div class="inv-topbar-right">
        <button type="button" class="inv-btn inv-btn-print"
          onclick="window.open('PrintInvoice_Enhanced.aspx?inv=<%= Request.QueryString["inv"] %>', '_blank')">
          <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <polyline points="6 9 6 2 18 2 18 9"/>
            <path d="M6 18H4a2 2 0 0 1-2-2v-5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v5a2 2 0 0 1-2 2h-2"/>
            <rect x="6" y="14" width="12" height="8"/>
          </svg>
          Print Invoice
        </button>
        <asp:Button ID="btnBack" runat="server" Text="← Back to List" CssClass="inv-btn inv-btn-back"
          OnClick="btnBack_Click" />
      </div>
    </div>

    <!-- STATUS MESSAGE -->
    <asp:Panel ID="pnlMessage" runat="server" Visible="false">
      <div class="inv-alert" id="divMessage" runat="server"></div>
    </asp:Panel>

    <!-- MAIN CONTENT -->
    <div class="inv-body">

      <!-- LEFT: Invoice Info + Customer + Summary -->
      <div class="inv-left">

        <!-- Invoice Info Card -->
        <div class="inv-card">
          <div class="inv-card-header blue-h">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
              <polyline points="14 2 14 8 20 8"/>
            </svg>
            Invoice Information
          </div>
          <div class="inv-card-body">
            <div class="inv-info-grid">
              <div class="inv-info-row">
                <span class="inv-info-label">Invoice No.</span>
                <asp:Label ID="lblInvoiceNumber" runat="server" CssClass="inv-info-value inv-badge-blue"></asp:Label>
              </div>
              <div class="inv-info-row">
                <span class="inv-info-label">Date</span>
                <asp:Label ID="lblInvoiceDate" runat="server" CssClass="inv-info-value"></asp:Label>
              </div>
              <div class="inv-info-row">
                <span class="inv-info-label">Sales Mode</span>
                <asp:Label ID="lblSalesMode" runat="server" CssClass="inv-info-value"></asp:Label>
              </div>
              <div class="inv-info-row">
                <span class="inv-info-label">Salesman</span>
                <asp:Label ID="lblSalesman" runat="server" CssClass="inv-info-value"></asp:Label>
              </div>
              <div class="inv-info-row">
                <span class="inv-info-label">Created</span>
                <asp:Label ID="lblCreatedDate" runat="server" CssClass="inv-info-value"></asp:Label>
              </div>
            </div>
          </div>
        </div>

        <!-- Customer Card -->
        <div class="inv-card">
          <div class="inv-card-header green-h">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
              <circle cx="12" cy="7" r="4"/>
            </svg>
            Customer Information
          </div>
          <div class="inv-card-body">
            <div class="inv-info-grid">
              <div class="inv-info-row">
                <span class="inv-info-label">Name</span>
                <asp:Label ID="lblCustomerName" runat="server" CssClass="inv-info-value inv-bold"></asp:Label>
              </div>
              <div class="inv-info-row">
                <span class="inv-info-label">Phone</span>
                <asp:Label ID="lblCustomerPhone" runat="server" CssClass="inv-info-value"></asp:Label>
              </div>
            </div>
          </div>
        </div>

        <!-- Payment Summary Card -->
        <div class="inv-card">
          <div class="inv-card-header teal-h">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <line x1="12" y1="1" x2="12" y2="23"/>
              <path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/>
            </svg>
            Payment Summary
          </div>
          <div class="inv-card-body">
            <div class="inv-summary-rows">
              <div class="inv-sum-row">
                <span class="inv-sum-label">Subtotal</span>
                <asp:Label ID="lblSubtotal" runat="server" CssClass="inv-sum-value"></asp:Label>
              </div>
              <div class="inv-sum-row">
                <span class="inv-sum-label">Total GST</span>
                <asp:Label ID="lblTotalGST" runat="server" CssClass="inv-sum-value"></asp:Label>
              </div>
              <div class="inv-sum-row">
                <span class="inv-sum-label">Discount</span>
                <asp:Label ID="lblTotalDiscount" runat="server" CssClass="inv-sum-value inv-red"></asp:Label>
              </div>
              <div class="inv-sum-row inv-sum-total">
                <span class="inv-sum-label">Net Amount</span>
                <asp:Label ID="lblTotalAmount" runat="server" CssClass="inv-sum-value inv-sum-net"></asp:Label>
              </div>
              <div class="inv-sum-divider"></div>
              <div class="inv-sum-row">
                <span class="inv-sum-label">Payment Mode</span>
                <asp:Label ID="lblPaymentMode" runat="server" CssClass="inv-info-value inv-badge-green"></asp:Label>
              </div>
              <div class="inv-sum-row">
                <span class="inv-sum-label">Amount Paid</span>
                <asp:Label ID="lblAmountPaid" runat="server" CssClass="inv-sum-value"></asp:Label>
              </div>
              <div class="inv-sum-row">
                <span class="inv-sum-label">Change</span>
                <asp:Label ID="lblChangeAmount" runat="server" CssClass="inv-sum-value"></asp:Label>
              </div>
            </div>
          </div>
        </div>

      </div><!-- /inv-left -->

      <!-- RIGHT: Items Grid -->
      <div class="inv-right">
        <div class="inv-card inv-card-full">
          <div class="inv-card-header purple-h">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <line x1="8" y1="6" x2="21" y2="6"/><line x1="8" y1="12" x2="21" y2="12"/>
              <line x1="8" y1="18" x2="21" y2="18"/>
              <line x1="3" y1="6" x2="3.01" y2="6"/><line x1="3" y1="12" x2="3.01" y2="12"/>
              <line x1="3" y1="18" x2="3.01" y2="18"/>
            </svg>
            Invoice Items
            <span class="item-count-badge">
              <asp:Label ID="lblItemCount" runat="server" Text="0 items"></asp:Label>
            </span>
          </div>
          <div class="inv-card-body no-pad">
            <asp:GridView ID="gvItems" runat="server" CssClass="inv-table" AutoGenerateColumns="false"
              OnRowDataBound="gvItems_RowDataBound">
              <Columns>
                <asp:TemplateField HeaderText="#" ItemStyle-CssClass="tc">
                  <ItemTemplate><%# Container.DataItemIndex + 1 %></ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="ItemCode"    HeaderText="Code"      ItemStyle-Width="90px" />
                <asp:BoundField DataField="ItemName"    HeaderText="Item Name" />
                <asp:BoundField DataField="UOM"         HeaderText="UOM"       ItemStyle-Width="55px"  ItemStyle-CssClass="tc" />
                <asp:BoundField DataField="Quantity"    HeaderText="Qty"       ItemStyle-Width="60px"  ItemStyle-CssClass="tr" DataFormatString="{0:N2}" />
                <asp:BoundField DataField="Price"       HeaderText="Rate (₹)"  ItemStyle-Width="90px"  ItemStyle-CssClass="tr" DataFormatString="{0:N2}" />
                <asp:BoundField DataField="Discount"    HeaderText="Disc %"    ItemStyle-Width="65px"  ItemStyle-CssClass="tr" DataFormatString="{0:N2}" />
                <asp:BoundField DataField="GSTPer"      HeaderText="GST %"     ItemStyle-Width="65px"  ItemStyle-CssClass="tr" DataFormatString="{0:N2}" />
                <asp:BoundField DataField="GSTAmount"   HeaderText="GST (₹)"   ItemStyle-Width="80px"  ItemStyle-CssClass="tr" DataFormatString="{0:N2}" />
                <asp:BoundField DataField="TotalAmount" HeaderText="Total (₹)" ItemStyle-Width="95px"  ItemStyle-CssClass="tr bold-col" DataFormatString="{0:N2}" />
              </Columns>
              <EmptyDataTemplate>
                <div class="inv-empty">
                  <svg width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="#ccc" stroke-width="1.5">
                    <path d="M6 2L3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"/>
                    <line x1="3" y1="6" x2="21" y2="6"/>
                  </svg>
                  <p>No items found for this invoice.</p>
                </div>
              </EmptyDataTemplate>
            </asp:GridView>
          </div>
        </div>

        <!-- GST Breakdown Card -->
        <div class="inv-card inv-card-full">
          <div class="inv-card-header orange-h">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <circle cx="12" cy="12" r="10"/>
              <line x1="12" y1="8" x2="12" y2="12"/>
              <line x1="12" y1="16" x2="12.01" y2="16"/>
            </svg>
            GST Breakdown
          </div>
          <div class="inv-card-body">
            <asp:Repeater ID="rptGST" runat="server">
              <HeaderTemplate>
                <table class="gst-table">
                  <thead><tr>
                    <th>GST %</th><th>Taxable Amt (₹)</th>
                    <th>CGST %</th><th>CGST (₹)</th>
                    <th>SGST %</th><th>SGST (₹)</th>
                    <th>Total GST (₹)</th>
                  </tr></thead>
                  <tbody>
              </HeaderTemplate>
              <ItemTemplate>
                <tr>
                  <td class="tc"><%# Eval("GSTPer", "{0:N2}") %>%</td>
                  <td class="tr">₹<%# Eval("TaxableAmt", "{0:N2}") %></td>
                  <td class="tc"><%# Eval("HalfPct", "{0:N2}") %>%</td>
                  <td class="tr">₹<%# Eval("CGST", "{0:N2}") %></td>
                  <td class="tc"><%# Eval("HalfPct", "{0:N2}") %>%</td>
                  <td class="tr">₹<%# Eval("SGST", "{0:N2}") %></td>
                  <td class="tr gst-total-col">₹<%# Eval("TotalGST", "{0:N2}") %></td>
                </tr>
              </ItemTemplate>
              <FooterTemplate>
                  </tbody>
                </table>
              </FooterTemplate>
            </asp:Repeater>
          </div>
        </div>

      </div><!-- /inv-right -->

    </div><!-- /inv-body -->
  </div><!-- /inv-wrapper -->

  <style>
    :root {
      --blue:   #0056b3; --blue-lt:   #e8f0fe;
      --green:  #1a7a3f; --green-lt:  #e6f4ec;
      --teal:   #0e7490; --teal-lt:   #e0f7fa;
      --purple: #5b21b6; --purple-lt: #f0ebff;
      --orange: #c45c0a; --orange-lt: #fff0e6;
      --red:    #b91c1c;
      --border: #e2e6ea;
      --bg:     #f0f2f5;
      --text:   #1a202c;
      --muted:  #6b7280;
      --radius: 10px;
      --shadow: 0 2px 8px rgba(0,0,0,.08);
    }

    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

    .inv-wrapper {
      background: var(--bg);
      min-height: 100vh;
      font-family: 'Segoe UI', system-ui, sans-serif;
      font-size: 14px;
      color: var(--text);
    }

    /* ── Top bar ── */
    .inv-topbar {
      background: linear-gradient(135deg, #003d82, #0070d4);
      padding: 0 24px;
      height: 62px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      box-shadow: 0 2px 12px rgba(0,86,179,.3);
    }

    .inv-topbar-left { display: flex; align-items: center; gap: 14px; }
    .inv-brand-icon {
      width: 40px; height: 40px;
      background: rgba(255,255,255,.15);
      border-radius: 8px;
      display: flex; align-items: center; justify-content: center;
      border: 1px solid rgba(255,255,255,.2);
    }
    .inv-title    { font-size: 18px; font-weight: 700; color: #fff; }
    .inv-subtitle { font-size: 12px; color: rgba(255,255,255,.7); margin-top: 1px; }
    .inv-topbar-right { display: flex; gap: 10px; }

    .inv-btn {
      padding: 8px 18px;
      border-radius: 6px;
      font-size: 13px;
      font-weight: 600;
      cursor: pointer;
      border: none;
      display: inline-flex;
      align-items: center;
      gap: 6px;
      transition: all .2s;
      text-decoration: none;
    }
    .inv-btn-print { background: #fff; color: var(--blue); }
    .inv-btn-print:hover { background: #e8f0fe; }
    .inv-btn-back  { background: rgba(255,255,255,.15); color: #fff; border: 1px solid rgba(255,255,255,.3); }
    .inv-btn-back:hover { background: rgba(255,255,255,.25); }

    /* ── Alert ── */
    .inv-alert {
      margin: 12px 20px 0;
      padding: 12px 16px;
      border-radius: 8px;
      font-weight: 500;
      font-size: 14px;
      border-left: 4px solid #888;
      background: #f8f9fa;
    }

    /* ── Body layout ── */
    .inv-body {
      display: flex;
      gap: 18px;
      padding: 18px 20px 28px;
    }

    .inv-left  { display: flex; flex-direction: column; gap: 16px; width: 300px; flex-shrink: 0; }
    .inv-right { flex: 1; display: flex; flex-direction: column; gap: 16px; min-width: 0; }

    /* ── Cards ── */
    .inv-card {
      background: #fff;
      border-radius: var(--radius);
      box-shadow: var(--shadow);
      border: 1px solid var(--border);
      overflow: hidden;
    }
    .inv-card-full { width: 100%; }

    .inv-card-header {
      display: flex;
      align-items: center;
      gap: 8px;
      padding: 10px 16px;
      font-size: 12px;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: .5px;
    }
    .blue-h   { background: var(--blue-lt);   color: var(--blue);   border-bottom: 2px solid var(--blue);   }
    .green-h  { background: var(--green-lt);  color: var(--green);  border-bottom: 2px solid var(--green);  }
    .teal-h   { background: var(--teal-lt);   color: var(--teal);   border-bottom: 2px solid var(--teal);   }
    .purple-h { background: var(--purple-lt); color: var(--purple); border-bottom: 2px solid var(--purple); }
    .orange-h { background: var(--orange-lt); color: var(--orange); border-bottom: 2px solid var(--orange); }

    .item-count-badge {
      margin-left: auto;
      background: rgba(255,255,255,.5);
      border: 1px solid rgba(91,33,182,.3);
      border-radius: 12px;
      padding: 2px 10px;
      font-size: 11px;
    }

    .inv-card-body { padding: 14px 16px; }
    .no-pad { padding: 0; }

    /* ── Info grid ── */
    .inv-info-grid { display: flex; flex-direction: column; gap: 8px; }
    .inv-info-row  { display: flex; justify-content: space-between; align-items: center; gap: 8px; }
    .inv-info-label {
      font-size: 11px; font-weight: 600; color: var(--muted);
      text-transform: uppercase; letter-spacing: .4px; flex-shrink: 0;
    }
    .inv-info-value { font-size: 13px; font-weight: 600; text-align: right; }
    .inv-bold { font-size: 14px !important; }

    .inv-badge-blue  { background: var(--blue-lt);  color: var(--blue);  padding: 2px 10px; border-radius: 12px; font-size: 12px !important; }
    .inv-badge-green { background: var(--green-lt); color: var(--green); padding: 2px 10px; border-radius: 12px; font-size: 12px !important; }

    /* ── Summary rows ── */
    .inv-summary-rows { display: flex; flex-direction: column; gap: 6px; }
    .inv-sum-row {
      display: flex; justify-content: space-between; align-items: center;
      padding: 6px 10px;
      background: #f8f9fc;
      border-radius: 6px;
      border-left: 3px solid var(--border);
    }
    .inv-sum-total { background: #e8f4e8; border-left-color: var(--green); margin-top: 4px; }
    .inv-sum-divider { height: 1px; background: var(--border); margin: 4px 0; }
    .inv-sum-label { font-size: 11px; font-weight: 600; color: var(--muted); text-transform: uppercase; }
    .inv-sum-value { font-size: 15px; font-weight: 700; color: var(--blue); }
    .inv-sum-net   { font-size: 18px !important; color: var(--green) !important; }
    .inv-red       { color: var(--red) !important; }

    /* ── Invoice table ── */
    .inv-table { width: 100%; border-collapse: collapse; font-size: 13px; }
    .inv-table thead tr { background: linear-gradient(135deg, #1e3a5f, #0056b3); }
    .inv-table thead th {
      padding: 11px 13px; color: #fff;
      font-size: 11px; font-weight: 600;
      text-transform: uppercase; letter-spacing: .4px;
      text-align: left; border: none;
    }
    .inv-table thead th.tr { text-align: right; }
    .inv-table thead th.tc { text-align: center; }
    .inv-table tbody td { padding: 10px 13px; border-bottom: 1px solid #eef0f3; }
    .inv-table tbody tr:nth-child(even) td { background: #f8f9fc; }
    .inv-table tbody tr:hover td { background: #eef3ff !important; }
    .tc { text-align: center !important; }
    .tr { text-align: right  !important; }
    .bold-col { font-weight: 700; color: var(--blue); }

    .inv-empty { text-align: center; padding: 40px 20px; color: var(--muted); }
    .inv-empty p { margin-top: 10px; font-size: 14px; color: #aaa; }

    /* ── GST table ── */
    .gst-table { width: 100%; border-collapse: collapse; font-size: 13px; }
    .gst-table thead tr { background: #f8f9fc; }
    .gst-table thead th {
      padding: 9px 12px; font-size: 11px; font-weight: 700;
      color: var(--muted); text-transform: uppercase;
      border-bottom: 2px solid var(--border);
    }
    .gst-table tbody td { padding: 9px 12px; border-bottom: 1px solid #eef0f3; }
    .gst-table tbody tr:hover td { background: #f0f6ff; }
    .gst-total-col { font-weight: 700; color: var(--teal); }

    /* ── Responsive ── */
    @media (max-width: 960px) {
      .inv-body { flex-direction: column; }
      .inv-left { width: 100%; flex-direction: row; flex-wrap: wrap; }
      .inv-left .inv-card { flex: 1; min-width: 250px; }
    }
    @media (max-width: 600px) {
      .inv-topbar { padding: 0 14px; }
      .inv-body   { padding: 12px; gap: 12px; }
      .inv-left   { flex-direction: column; }
      .inv-topbar-right .inv-btn-print { display: none; }
    }
  </style>

</asp:Content>
