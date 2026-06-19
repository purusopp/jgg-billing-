<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Sales.aspx.cs" Inherits="LoanManagement.Sales"
  MasterPageFile="~/Site.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
  <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePageMethods="true"></asp:ScriptManager>

  <!-- Google Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Teko:wght@400;500;600;700&family=Source+Sans+3:wght@400;600;700;900&family=Roboto+Mono:wght@400;600;700&display=swap" rel="stylesheet"/>

  <script>
      // ── CUSTOMER MODAL ──
      function openCustomerModal() {
          document.getElementById('customerModal').style.display = 'flex';
          setTimeout(function () { var el = document.getElementById('modalCustomerName'); if (el) el.focus(); }, 150);
      }
      function closeCustomerModal() {
          document.getElementById('customerModal').style.display = 'none';
          clearCustomerModalFields();
      }
      function clearCustomerModalFields() {
          ['modalCustomerName', 'modalCustomerPhone', 'modalCustomerCode', 'modalCustomerAddress'].forEach(function (id) {
              var el = document.getElementById(id); if (el) el.value = '';
          });
          var e = document.getElementById('customerModalError');
          if (e) { e.textContent = ''; e.style.display = 'none'; }
      }
      function saveCustomerFromModal() {
          var name = (document.getElementById('modalCustomerName') || {}).value || '';
          var phone = (document.getElementById('modalCustomerPhone') || {}).value || '';
          var code = (document.getElementById('modalCustomerCode') || {}).value || '';
          var addr = (document.getElementById('modalCustomerAddress') || {}).value || '';
          var errEl = document.getElementById('customerModalError');
          name = name.trim(); phone = phone.trim();
          if (!name) { if (errEl) { errEl.textContent = 'Customer Name is required.'; errEl.style.display = 'block'; } return; }
          if (phone && !/^\d{10}$/.test(phone)) { if (errEl) { errEl.textContent = 'Phone must be 10 digits.'; errEl.style.display = 'block'; } return; }
          document.getElementById('<%=hdnNewCustomerName.ClientID%>').value = name;
          document.getElementById('<%=hdnNewCustomerPhone.ClientID%>').value = phone;
          document.getElementById('<%=hdnNewCustomerCode.ClientID%>').value = code;
          document.getElementById('<%=hdnNewCustomerAddress.ClientID%>').value = addr;
          __doPostBack('<%=btnSaveCustomer.UniqueID%>', '');
      }
      // Show customer info chip when dropdown changes
      function onCustomerChange(ddl) {
          var opt = ddl.options[ddl.selectedIndex];
          var phone = opt.getAttribute('data-phone') || '';
          var nameChip = document.getElementById('customerChip');
          var phoneEl = document.getElementById('<%=txtCustomerPhone.ClientID%>');
          if (phoneEl) phoneEl.value = phone;
          if (nameChip) {
              if (ddl.value) {
                  nameChip.innerHTML = '<span class="chip-icon">👤</span>' + opt.text +
                      (phone ? ' <span class="chip-phone">📞 ' + phone + '</span>' : '');
                  nameChip.style.display = 'flex';
              } else { nameChip.style.display = 'none'; }
          }
          __doPostBack('<%=ddlCustomer.UniqueID%>', '');
      }

      // ── CORE POS ──
      function searchAndAddItemByCode() {
          var itemCode = document.getElementById('<%=txtItemCode.ClientID%>').value.trim();
          if (!itemCode) { showToast('Please enter an item code', 'warning'); return false; }
          __doPostBack('<%=btnSearchAndAddItem.UniqueID%>', ''); return false;
      }
      function searchItemByCode() {
          if (document.getElementById('<%=txtItemCode.ClientID%>').value)
              __doPostBack('<%=btnSearchItem.UniqueID%>', '');
      }
      function calculateLineTotal() {
          try {
              var qty = parseFloat(document.getElementById('<%=txtQuantity.ClientID%>').value) || 0;
              var price = parseFloat(document.getElementById('<%=txtPrice.ClientID%>').value) || 0;
              var gst = parseFloat(document.getElementById('<%=ddlGST.ClientID%>').value) || 0;
              var discount = parseFloat(document.getElementById('<%=txtDiscount.ClientID%>').value) || 0;
              var lineTotal = qty * price;
              var discAmt = (lineTotal * discount) / 100;
              var discTotal = lineTotal - discAmt;
              var gstAmt = (discTotal * gst) / 100;
              document.getElementById('<%=txtTotalPrice.ClientID%>').value = (discTotal + gstAmt).toFixed(2);
          } catch (e) { }
      }
      function selectItem(itemId, itemName, itemCode, price) {
          try {
              document.getElementById('<%=txtItemCode.ClientID%>').value = itemCode;
              document.getElementById('<%=txtItemName.ClientID%>').value = itemName;
              document.getElementById('<%=txtPrice.ClientID%>').value = price.toFixed(2);
              document.getElementById('<%=txtQuantity.ClientID%>').value = '1';
              document.getElementById('<%=txtDiscount.ClientID%>').value = '0';
              document.getElementById('<%=ddlGST.ClientID%>').selectedIndex = 0;
              calculateLineTotal();
          } catch (e) { }
      }

      // ── COMBO DUAL-LIST PICKER ──
      function onComboDdlChange() {
          // Reset picker when combo item changes
          comboClearRight();
      }
      function comboMoveRight() {
          var left = document.getElementById('lstAvailable');
          var right = document.getElementById('lstSelected');
          Array.from(left.selectedOptions).forEach(function (opt) {
              right.appendChild(opt.cloneNode(true));
              left.removeChild(opt);
          });
      }
      function comboMoveLeft() {
          var left = document.getElementById('lstAvailable');
          var right = document.getElementById('lstSelected');
          Array.from(right.selectedOptions).forEach(function (opt) {
              left.appendChild(opt.cloneNode(true));
              right.removeChild(opt);
          });
          // Re-sort left: Small, Medium, Big
          sortList(left);
      }
      function comboMoveAll() {
          var left = document.getElementById('lstAvailable');
          var right = document.getElementById('lstSelected');
          Array.from(left.options).forEach(function (opt) {
              right.appendChild(opt.cloneNode(true));
          });
          left.innerHTML = '';
      }
      function comboClearRight() {
          var left = document.getElementById('lstAvailable');
          var right = document.getElementById('lstSelected');
          Array.from(right.options).forEach(function (opt) { left.appendChild(opt.cloneNode(true)); });
          right.innerHTML = '';
          sortList(left);
      }
      function sortList(sel) {
          var order = ['Small', 'Medium', 'Big'];
          Array.from(sel.options)
              .sort(function (a, b) { return order.indexOf(a.value) - order.indexOf(b.value); })
              .forEach(function (opt) { sel.appendChild(opt); });
      }
      function addComboFromPicker() {
          var dd = document.getElementById('<%=ddlComboItems.ClientID%>');
          if (!dd || dd.value === '') { showToast('Please select a Combo Item first', 'warning'); return; }
          var right = document.getElementById('lstSelected');
          var sizes = Array.from(right.options).map(function (o) { return o.value; });
          if (sizes.length === 0) { showToast('Please move at least one size to the Selected list', 'warning'); return; }
          document.getElementById('<%=hdnComboSizes.ClientID%>').value = sizes.join(',');
          __doPostBack('<%=btnAddComboItems.UniqueID%>', '');
      }
      // Keep old addComboItems for any lingering references
      function addComboItems() { addComboFromPicker(); }
      function addSingleComboItem() {
          var dd = document.getElementById('<%=ddlComboItems.ClientID%>');
          if (!dd || dd.value === '') { showToast('Please select a Combo Item first', 'warning'); return; }
          var opt = dd.options[dd.selectedIndex];
          document.getElementById('<%=hdnComboSizes.ClientID%>').value = opt.getAttribute('data-size') || '';
          __doPostBack('<%=btnAddComboItems.UniqueID%>', '');
      }

      // ── ITEM FROM DROPDOWN ──
      function addItemFromDropdown(dropdownId, itemType) {
          try {
              var dd = document.getElementById(dropdownId);
              if (!dd || dd.value === '') { showToast('Please select an item from the ' + itemType + ' dropdown', 'warning'); return; }
              var opt = dd.options[dd.selectedIndex];
              var salesMode = document.getElementById('<%=ddlSalesMode.ClientID%>');
              var isOffer = salesMode && salesMode.value === 'Offer';
              var offerPrice = parseFloat(opt.getAttribute('data-offer-price') || '0');
              var normalPrice = parseFloat(opt.getAttribute('data-price'));
              var usePrice = (isOffer && offerPrice > 0) ? offerPrice : normalPrice;
              document.getElementById('<%=txtItemCode.ClientID%>').value = opt.getAttribute('data-item-code');
              document.getElementById('<%=txtItemName.ClientID%>').value = opt.getAttribute('data-item-name');
              document.getElementById('<%=txtPrice.ClientID%>').value = usePrice.toFixed(2);
              document.getElementById('<%=txtOfferPrice.ClientID%>').value = offerPrice > 0 ? offerPrice.toFixed(2) : '';
              document.getElementById('<%=txtQuantity.ClientID%>').value = '1';
              document.getElementById('<%=txtDiscount.ClientID%>').value = '0';
              document.getElementById('<%=ddlGST.ClientID%>').value = opt.getAttribute('data-gst');
              document.getElementById('<%=ddlUOM.ClientID%>').value = opt.getAttribute('data-uom');
              dd.selectedIndex = 0;
              calculateLineTotal();
              showToast(opt.getAttribute('data-item-name') + ' selected. Adjust qty then click Add Item.', 'success');
              document.getElementById('<%=txtQuantity.ClientID%>').focus();
          } catch (e) { showToast('Error selecting item: ' + e.message, 'error'); }
      }

      // ── MULTI-ITEM QTY ROWS ──
      function addQtyRow() {
          var container = document.getElementById('multiItemRows');
          var row = document.createElement('div');
          row.className = 'qty-row';
          row.style.animation = 'rowSlideIn 0.25s ease';
          row.innerHTML =
              '<input type="text" class="field-input qi-code" placeholder="Item Code" oninput="lookupQtyRow(this)" />' +
              '<input type="text" class="field-input qi-name" placeholder="Item Name" readonly />' +
              '<input type="number" class="field-input qi-qty" placeholder="Qty" value="1" min="1" />' +
              '<input type="text" class="field-input qi-price" placeholder="Price" readonly />' +
              '<input type="text" class="field-input qi-offer" placeholder="Offer" readonly />' +
              '<input type="text" class="field-input qi-total" placeholder="Total" readonly />' +
              '<button type="button" class="qi-del-btn" onclick="removeQtyRow(this)" title="Remove">✕</button>';
          container.appendChild(row);
          row.querySelector('.qi-qty').addEventListener('input', function () { calcQtyRow(row); });
      }
      function removeQtyRow(btn) {
          var row = btn.closest('.qty-row');
          row.style.animation = 'rowSlideOut 0.2s ease';
          setTimeout(function () { if (row) row.remove(); }, 200);
      }
      function lookupQtyRow(input) {
          var code = input.value.trim().toLowerCase();
          var row = input.closest('.qty-row');
          var nameEl = row.querySelector('.qi-name'), priceEl = row.querySelector('.qi-price'),
              offerEl = row.querySelector('.qi-offer'), totalEl = row.querySelector('.qi-total');
          var ddl = document.getElementById('<%=ddlIndividualItems.ClientID%>');
          if (!ddl) return;
          var found = false;
          for (var i = 0; i < ddl.options.length; i++) {
              var opt = ddl.options[i];
              if (opt.getAttribute('data-item-code') && opt.getAttribute('data-item-code').toLowerCase() === code) {
                  nameEl.value = opt.getAttribute('data-item-name');
                  priceEl.value = parseFloat(opt.getAttribute('data-price')).toFixed(2);
                  var op = parseFloat(opt.getAttribute('data-offer-price') || '0');
                  offerEl.value = op > 0 ? op.toFixed(2) : '';
                  found = true; break;
              }
          }
          if (!found) { nameEl.value = ''; priceEl.value = ''; offerEl.value = ''; totalEl.value = ''; return; }
          calcQtyRow(row);
      }
      function calcQtyRow(row) {
          var qty = parseFloat(row.querySelector('.qi-qty').value) || 0;
          var price = parseFloat(row.querySelector('.qi-price').value) || 0;
          row.querySelector('.qi-total').value = (qty * price).toFixed(2);
      }
      function addAllQtyRows() {
          var rows = document.querySelectorAll('.qty-row'), added = 0;
          var ddl = document.getElementById('<%=ddlIndividualItems.ClientID%>');
        rows.forEach(function (row) {
            var code = row.querySelector('.qi-code').value.trim();
            var name = row.querySelector('.qi-name').value.trim();
            var qty = parseFloat(row.querySelector('.qi-qty').value) || 1;
            if (!code || !name) return;
            var opt = null;
            for (var i = 0; i < ddl.options.length; i++) {
                if (ddl.options[i].getAttribute('data-item-code') &&
                    ddl.options[i].getAttribute('data-item-code').toLowerCase() === code.toLowerCase()) { opt = ddl.options[i]; break; }
            }
            if (!opt) return;
            document.getElementById('<%=txtItemCode.ClientID%>').value = code;
          document.getElementById('<%=txtItemName.ClientID%>').value = name;
          document.getElementById('<%=txtPrice.ClientID%>').value = parseFloat(opt.getAttribute('data-price')).toFixed(2);
          document.getElementById('<%=txtQuantity.ClientID%>').value=qty;
        document.getElementById('<%=txtDiscount.ClientID%>').value = '0';
          document.getElementById('<%=ddlGST.ClientID%>').value = opt.getAttribute('data-gst') || '0';
          document.getElementById('<%=ddlUOM.ClientID%>').value = opt.getAttribute('data-uom') || 'PC';
          added++;
      });
        if (added > 0) { document.getElementById('<%=hdnBatchAdd.ClientID%>').value = 'true'; __doPostBack('<%=btnBatchAdd.UniqueID%>', ''); }
          else showToast('No valid items in qty rows to add.', 'warning');
      }

      // ── TOAST ──
      function showToast(msg, type) {
          var t = document.getElementById('posToast');
          if (!t) { t = document.createElement('div'); t.id = 'posToast'; t.className = 'pos-toast'; document.body.appendChild(t); }
          t.textContent = msg; t.className = 'pos-toast ' + type; t.style.opacity = '1';
          clearTimeout(window._toastTimer);
          window._toastTimer = setTimeout(function () { t.style.opacity = '0'; }, 3000);
      }

      // ── SALES MODE: toggle offer price highlight ──
      function onSalesModeChange(sel) {
          var isOffer = sel.value === 'Offer';
          document.querySelectorAll('.col-offer, .field-offer').forEach(function (el) {
              el.style.fontWeight = isOffer ? '800' : '';
              el.style.color = isOffer ? '#7c3aed' : '';
          });
      }

      // ── EDIT MODE UI ──
      function setEditModeUI(isEdit) {
          var addBtn = document.getElementById('<%=btnAddItem.ClientID%>');
          var cancelBtn = document.getElementById('btnCancelEdit');
          var editBanner = document.getElementById('editModeBanner');
          var priceHint = document.getElementById('priceEditHint');
          if (isEdit) {
              if (addBtn) { addBtn.style.background = '#0e6e8c'; addBtn.style.boxShadow = '0 0 0 3px rgba(14,110,140,0.2)'; }
              if (cancelBtn) cancelBtn.style.display = 'inline-flex';
              if (editBanner) editBanner.style.display = 'flex';
              if (priceHint) priceHint.style.display = 'inline';
              // Make price fields visually editable
              ['<%=txtPrice.ClientID%>', '<%=txtOfferPrice.ClientID%>'].forEach(function(id){
                  var el = document.getElementById(id);
                  if (el) { el.style.borderColor = '#0e6e8c'; el.style.background = '#f0f7fb'; }
              });
          } else {
              if (addBtn) { addBtn.style.background = ''; addBtn.style.boxShadow = ''; }
              if (cancelBtn) cancelBtn.style.display = 'none';
              if (editBanner) editBanner.style.display = 'none';
              if (priceHint) priceHint.style.display = 'none';
              ['<%=txtPrice.ClientID%>', '<%=txtOfferPrice.ClientID%>'].forEach(function(id){
                  var el = document.getElementById(id);
                  if (el) { el.style.borderColor = ''; el.style.background = ''; }
              });
          }
      }
      function cancelEditMode() {
          document.getElementById('<%=hdnEditRowId.ClientID%>').value = '';
          // Clear item fields
          ['<%=txtItemCode.ClientID%>','<%=txtItemName.ClientID%>','<%=txtPrice.ClientID%>',
           '<%=txtOfferPrice.ClientID%>','<%=txtTotalPrice.ClientID%>','<%=txtDiscount.ClientID%>'].forEach(function(id){
              var el = document.getElementById(id); if (el) el.value = '';
          });
          var q = document.getElementById('<%=txtQuantity.ClientID%>'); if (q) q.value = '1';
          var addBtn = document.getElementById('<%=btnAddItem.ClientID%>');
          if (addBtn) addBtn.innerText = '+ Add Item';
          setEditModeUI(false);
      }
      // Detect when server sets edit mode (button text changes to "Update Item")
      window.addEventListener('DOMContentLoaded', function () {
          var addBtn = document.getElementById('<%=btnAddItem.ClientID%>');
          if (addBtn && addBtn.value && addBtn.value.indexOf('Update') !== -1) {
              setEditModeUI(true);
          }
          // Also watch hidden field
          var hdn = document.getElementById('<%=hdnEditRowId.ClientID%>');
          if (hdn && hdn.value && hdn.value.trim() !== '') {
              setEditModeUI(true);
          }
      });

      // ── PRINT INVOICE ──
      function doPrint(invNum) {
          if (!invNum) { showToast('Save the invoice first.', 'warning'); return; }
          window.open('PrintInvoice.aspx?inv=' + encodeURIComponent(invNum), '_blank', 'width=900,height=700');
      }

      // ── SPLIT PAYMENT CALCULATOR ──
      function calcSplitTotal() {
          var upi  = parseFloat(document.getElementById('<%=txtUPIAmount.ClientID%>').value)  || 0;
          var card = parseFloat(document.getElementById('<%=txtCardAmount.ClientID%>').value) || 0;
          var cash = parseFloat(document.getElementById('<%=txtCashAmount.ClientID%>').value) || 0;
          var totalPaid = upi + card + cash;

          // Update Total Paid field
          var paidEl = document.getElementById('<%=txtAmountPaid.ClientID%>');
          if (paidEl) paidEl.value = totalPaid.toFixed(2);

          // Read Net Amount from summary label
          var netText = (document.getElementById('lblNetAmount') || {}).textContent || '0';
          var net = parseFloat(netText.replace(/[^0-9.]/g, '')) || 0;

          var balance = totalPaid - net;
          var chgEl = document.getElementById('<%=txtChange.ClientID%>');
          if (chgEl) chgEl.value = balance.toFixed(2);

          // Colour balance box: green = overpaid/exact, red = short
          var box = document.getElementById('balanceBox');
          if (box) {
              box.style.background = balance >= 0 ? '#e6faf0' : '#fff0f0';
              box.style.borderColor = balance >= 0 ? '#1a7a3e' : '#b91c1c';
          }
          if (chgEl) chgEl.style.color = balance >= 0 ? '#1a7a3e' : '#b91c1c';

          // Auto-set payment mode in hidden dropdown
          var mode = 'Split';
          if (upi > 0 && card === 0 && cash === 0) mode = 'UPI';
          else if (card > 0 && upi === 0 && cash === 0) mode = 'Card';
          else if (cash > 0 && upi === 0 && card === 0) mode = 'Cash';
          var ddl = document.getElementById('<%=ddlPaymentMode.ClientID%>');
          if (ddl) { var it = ddl.querySelector('option[value="'+mode+'"]'); if (it) ddl.value = mode; }
      }
      // Legacy alias (for any remaining references)
      function calcChange() { calcSplitTotal(); }
  </script>

  <div class="pos-wrapper">

    <!-- ═══ TOP BAR ═══ -->
    <div class="pos-topbar">
      <div class="pos-brand">
        <div class="brand-icon">
          <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2.2">
            <path d="M6 2L3 6v14a2 2 0 002 2h14a2 2 0 002-2V6l-3-4z"/>
            <line x1="3" y1="6" x2="21" y2="6"/>
            <path d="M16 10a4 4 0 01-8 0"/>
          </svg>
        </div>
        <div>
          <span class="brand-name">JGG Mart</span>
          <span class="brand-sub">Billing &amp; Point of Sale</span>
        </div>
      </div>
      <div class="pos-topbar-center">
        <div class="clock-display">
          <span id="currentDate"></span>
          <span class="clock-sep">|</span>
          <span id="currentTime" class="clock-time"></span>
        </div>
      </div>
      <div class="pos-topbar-right">
        <asp:Button ID="btnViewInvoices" runat="server" Text="📋 Invoices" CssClass="topbar-btn topbar-btn-secondary"
          OnClick="btnViewInvoices_Click" CausesValidation="false"/>
        <asp:Button ID="btnNewInvoice" runat="server" Text="+ New Invoice" CssClass="topbar-btn topbar-btn-primary"
          OnClick="btnNewInvoice_Click" CausesValidation="false"/>
      </div>
    </div>

    <!-- ═══ MESSAGE ═══ -->
    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="msg-bar">
      <div id="divMessage" runat="server" class="pos-alert"></div>
    </asp:Panel>

    <!-- ═══ INVOICE FORM ═══ -->
    <div class="pos-body" id="divInvoiceForm" runat="server">

      <!-- ROW 1: Invoice Header + Customer -->
      <div class="pos-row">

        <!-- Invoice Info Card -->
        <div class="pos-card pos-card-invoice">
          <div class="card-header-strip blue-strip">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 00-2 2v16a2 2 0 002 2h12a2 2 0 002-2V8z"/><polyline points="14 2 14 8 20 8"/></svg>
            Invoice Details
          </div>
          <div class="card-body">
            <div class="field-row-3">
              <div class="field-group">
                <label class="field-label">Invoice No.</label>
                <asp:TextBox ID="txtInvoiceNumber" runat="server" CssClass="field-input field-mono field-highlight" ReadOnly="true"></asp:TextBox>
              </div>
              <div class="field-group">
                <label class="field-label">Date</label>
                <asp:TextBox ID="txtInvoiceDate" runat="server" CssClass="field-input" TextMode="Date"></asp:TextBox>
              </div>
              <div class="field-group">
                <label class="field-label">Sales Mode</label>
                <asp:DropDownList ID="ddlSalesMode" runat="server" CssClass="field-select" onchange="onSalesModeChange(this)">
                  <asp:ListItem Value="Normal">Normal Price</asp:ListItem>
                  <asp:ListItem Value="Offer">Offer Price</asp:ListItem>
                </asp:DropDownList>
              </div>
              <div class="field-group">
                <label class="field-label">Salesman</label>
                <asp:DropDownList ID="ddlSalesman" runat="server" CssClass="field-select"></asp:DropDownList>
              </div>
              <div class="field-group">
                <label class="field-label">Discount Scheme</label>
                <asp:DropDownList ID="ddlDiscount" runat="server" CssClass="field-select"></asp:DropDownList>
              </div>
            </div>
          </div>
        </div>

        <!-- Customer Card -->
        <div class="pos-card pos-card-customer">
          <div class="card-header-strip green-strip">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
            Customer
            <button type="button" class="add-customer-btn" onclick="openCustomerModal()">+ New Customer</button>
          </div>
          <div class="card-body">
            <div class="field-group" style="margin-bottom:10px;">
              <label class="field-label">Select Customer</label>
              <asp:DropDownList ID="ddlCustomer" runat="server" CssClass="field-select"
                onchange="onCustomerChange(this)" AutoPostBack="false">
              </asp:DropDownList>
            </div>
            <!-- Customer info chip -->
            <div id="customerChip" class="customer-chip" style="display:none;"></div>
            <div class="field-row-2">
              <div class="field-group">
                <label class="field-label">Phone</label>
                <asp:TextBox ID="txtCustomerPhone" runat="server" CssClass="field-input field-mono" ReadOnly="true" Placeholder="Auto-filled"></asp:TextBox>
              </div>
            </div>
          </div>
        </div>

      </div>

      <!-- ROW 2: Item Entry -->
      <div class="pos-card pos-card-full">
        <div class="card-header-strip orange-strip">
          <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
          Add Item to Invoice
          <span class="strip-badge">Barcode / Code / Dropdown</span>
        </div>
        <div class="card-body">

          <!-- Barcode row -->
          <div class="barcode-row">
            <div class="field-group barcode-field">
              <label class="field-label">Item Code / Barcode</label>
              <div class="barcode-input-wrap">
                <svg class="barcode-icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="3" y1="5" x2="3" y2="19"/><line x1="7" y1="5" x2="7" y2="19"/><line x1="11" y1="5" x2="11" y2="19"/><line x1="15" y1="5" x2="15" y2="19"/><line x1="19" y1="5" x2="19" y2="19"/><line x1="21" y1="5" x2="21" y2="19"/></svg>
                <asp:TextBox ID="txtItemCode" runat="server" CssClass="field-input barcode-txt"
                  Placeholder="Scan or type item code…" onkeypress="if(event.key==='Enter'){searchAndAddItemByCode();return false;}"/>
              </div>
            </div>
            <asp:Button ID="btnSearchAndAddItem" runat="server" Text="🔍 Search & Add" CssClass="barcode-search-btn"
              OnClick="btnSearchAndAddItem_Click" CausesValidation="false"/>
            <asp:Button ID="btnSearchItem" runat="server" Text="Search" CssClass="btn-hidden"
              OnClick="btnSearchItem_Click" CausesValidation="false"/>
          </div>

          <!-- Edit Mode Banner -->
          <div id="editModeBanner" style="display:none;align-items:center;gap:10px;padding:8px 14px;background:#e6f4fb;border:1.5px solid #0e6e8c;border-radius:5px;margin-bottom:10px;font-family:'Source Sans 3',sans-serif;font-size:12.5px;font-weight:700;color:#0e6e8c;">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><path d="M11 4H4a2 2 0 00-2 2v14a2 2 0 002 2h14a2 2 0 002-2v-7"/><path d="M18.5 2.5a2.121 2.121 0 013 3L12 15l-4 1 1-4 9.5-9.5z"/></svg>
            EDIT MODE — Modify the values below (including Price &amp; Offer Price), then click <strong style="margin:0 3px;">✔ Update Item</strong> to save changes.
            <button type="button" onclick="cancelEditMode()" style="margin-left:auto;padding:3px 10px;border:1px solid #0e6e8c;border-radius:3px;background:#fff;color:#0e6e8c;font-size:11px;font-weight:700;cursor:pointer;">✕ Cancel</button>
          </div>

          <!-- Item fields grid -->
          <div class="item-fields-grid">
            <div class="field-group">
              <label class="field-label">Item Name</label>
              <asp:TextBox ID="txtItemName" runat="server" CssClass="field-input" ReadOnly="true" Placeholder="Auto-filled from search"></asp:TextBox>
            </div>
            <div class="field-group">
              <label class="field-label">Quantity</label>
              <asp:TextBox ID="txtQuantity" runat="server" CssClass="field-input field-number" TextMode="Number"
                value="1" onchange="calculateLineTotal()"></asp:TextBox>
            </div>
            <div class="field-group">
              <label class="field-label">Selling Price (₹) <span class="price-edit-hint" id="priceEditHint" style="display:none;color:#e67e00;font-size:10px;font-weight:700;">✎ EDITABLE</span></label>
              <asp:TextBox ID="txtPrice" runat="server" CssClass="field-input field-number field-price-editable" TextMode="Number" Min="0" step="0.01" onchange="calculateLineTotal()" oninput="calculateLineTotal()"></asp:TextBox>
            </div>
            <div class="field-group">
              <label class="field-label">Offer Price (₹)
                <span class="offer-badge">OFFER</span>
              </label>
              <asp:TextBox ID="txtOfferPrice" runat="server" CssClass="field-input field-offer field-price-editable" Placeholder="—" TextMode="Number" Min="0" step="0.01"></asp:TextBox>
            </div>
            <div class="field-group">
              <label class="field-label">GST %</label>
              <asp:DropDownList ID="ddlGST" runat="server" CssClass="field-select" onchange="calculateLineTotal()">
                <asp:ListItem Value="0">0% GST</asp:ListItem>
                <asp:ListItem Value="5">5% GST</asp:ListItem>
                <asp:ListItem Value="12">12% GST</asp:ListItem>
                <asp:ListItem Value="18">18% GST</asp:ListItem>
                <asp:ListItem Value="28">28% GST</asp:ListItem>
              </asp:DropDownList>
            </div>
            <div class="field-group">
              <label class="field-label">Discount %</label>
              <asp:TextBox ID="txtDiscount" runat="server" CssClass="field-input" value="0" onchange="calculateLineTotal()"></asp:TextBox>
            </div>
            <div class="field-group">
              <label class="field-label">UOM</label>
              <asp:DropDownList ID="ddlUOM" runat="server" CssClass="field-select">
                <asp:ListItem Value="PC">PC</asp:ListItem>
                <asp:ListItem Value="KG">KG</asp:ListItem>
                <asp:ListItem Value="LTR">LTR</asp:ListItem>
                <asp:ListItem Value="BOX">BOX</asp:ListItem>
                <asp:ListItem Value="SET">SET</asp:ListItem>
              </asp:DropDownList>
            </div>
            <div class="field-group">
              <label class="field-label">Line Total (₹)</label>
              <asp:TextBox ID="txtTotalPrice" runat="server" CssClass="field-input field-total" ReadOnly="true"></asp:TextBox>
            </div>
            <div class="field-group field-action">
              <label class="field-label">&nbsp;</label>
              <div style="display:flex;gap:7px;align-items:center;">
                <asp:Button ID="btnAddItem" runat="server" Text="+ Add Item" CssClass="add-item-btn"
                  OnClick="btnAddItem_Click"/>
                <button type="button" id="btnCancelEdit" onclick="cancelEditMode()" title="Cancel edit and clear fields"
                  style="display:none;padding:8px 14px;border:1.5px solid #b0c4d4;border-radius:4px;background:#f5f8fa;color:#6b7a8a;font-size:12px;font-weight:700;cursor:pointer;font-family:'Source Sans 3',sans-serif;">
                  ✕ Cancel
                </button>
              </div>
              <asp:HiddenField ID="hdnEditRowId" runat="server"/>
            </div>
          </div>

          <!-- Multiple Qty Rows -->
          <div class="multi-item-section">
            <div class="multi-item-header">
              <span class="multi-item-title">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
                Add Multiple Items (Qty Rows)
              </span>
              <button type="button" class="multi-add-row-btn" onclick="addQtyRow()">+ Add Row</button>
            </div>
            <!-- Qty rows header -->
            <div class="qty-row-header" id="qtyRowHeader" style="display:none;">
              <span>Item Code</span><span>Item Name</span><span>Qty</span><span>Price</span><span>Offer</span><span>Total</span><span></span>
            </div>
            <div id="multiItemRows" class="multi-item-rows"></div>
            <div class="multi-item-footer" id="multiItemFooter" style="display:none;">
              <button type="button" class="multi-commit-btn" onclick="addAllQtyRows()">
                ✚ Add All Rows to Invoice
              </button>
            </div>
          </div>

          <!-- Quick Select Bar -->
          <div class="quick-select-bar">
            <div class="quick-select-label">
              <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"/></svg>
              Quick Select
            </div>
            <div class="quick-select-fields">
              <!-- Individual Items -->
              <div class="quick-field">
                <label class="quick-field-label">Individual Item</label>
                <div class="quick-field-row">
                  <asp:DropDownList ID="ddlIndividualItems" runat="server" CssClass="field-select">
                    <asp:ListItem Value="">— Select Item —</asp:ListItem>
                  </asp:DropDownList>
                  <button type="button" class="quick-add-btn" onclick="addItemFromDropdown('<%=ddlIndividualItems.ClientID%>','Individual')">Add</button>
                </div>
              </div>
              <!-- Combo Items – OE-style dual-list picker -->
              <div class="quick-field combo-field combo-field-wide">
                <label class="quick-field-label">Combo Item + Sizes</label>
                <!-- Row 1: dropdown -->
                <div class="quick-field-row" style="margin-bottom:8px;">
                  <asp:DropDownList ID="ddlComboItems" runat="server" CssClass="field-select" onchange="onComboDdlChange()">
                    <asp:ListItem Value="">— Select Combo —</asp:ListItem>
                  </asp:DropDownList>
                </div>
                <!-- Row 2: dual-list picker -->
                <div class="combo-dual-picker">
                  <!-- LEFT: available sizes -->
                  <div class="combo-list-wrap">
                    <div class="combo-list-label">Available Sizes</div>
                    <select id="lstAvailable" class="combo-listbox" multiple size="4">
                      <option value="Small">Small</option>
                      <option value="Medium">Medium</option>
                      <option value="Big">Big</option>
                    </select>
                  </div>
                  <!-- Arrow buttons -->
                  <div class="combo-arrow-col">
                    <button type="button" class="combo-arrow-btn combo-arrow-right" onclick="comboMoveRight()" title="Move selected to right">&#8250;</button>
                    <button type="button" class="combo-arrow-btn combo-arrow-left"  onclick="comboMoveLeft()"  title="Move back to left">&#8249;</button>
                    <button type="button" class="combo-arrow-btn combo-arrow-all"   onclick="comboMoveAll()"   title="Move all right">&#187;</button>
                    <button type="button" class="combo-arrow-btn combo-arrow-none"  onclick="comboClearRight()" title="Clear all">&#171;</button>
                  </div>
                  <!-- RIGHT: selected sizes -->
                  <div class="combo-list-wrap">
                    <div class="combo-list-label">Selected Sizes</div>
                    <select id="lstSelected" class="combo-listbox combo-listbox-selected" multiple size="4"></select>
                  </div>
                  <!-- Add button -->
                  <div class="combo-add-col">
                    <button type="button" class="combo-add-final-btn" onclick="addComboFromPicker()">
                      <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="9 18 15 12 9 6"/></svg>
                      Add to<br/>Invoice
                    </button>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Hidden batch controls -->
          <asp:HiddenField ID="hdnBatchAdd" runat="server"/>
          <asp:HiddenField ID="hdnComboSizes" runat="server"/>
          <asp:Button ID="btnBatchAdd" runat="server" CssClass="btn-hidden" OnClick="btnBatchAdd_Click" CausesValidation="false"/>
          <asp:Button ID="btnAddComboItems" runat="server" CssClass="btn-hidden" OnClick="btnAddComboItems_Click" CausesValidation="false"/>

        </div>
      </div>

      <!-- ROW 3: Invoice Items Grid -->
      <div class="pos-card pos-card-full">
        <div class="card-header-strip purple-strip">
          <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="8" y1="6" x2="21" y2="6"/><line x1="8" y1="12" x2="21" y2="12"/><line x1="8" y1="18" x2="21" y2="18"/><line x1="3" y1="6" x2="3.01" y2="6"/><line x1="3" y1="12" x2="3.01" y2="12"/><line x1="3" y1="18" x2="3.01" y2="18"/></svg>
          Invoice Line Items
          <span class="item-count-badge" id="itemCountBadge">0 items</span>
        </div>
        <div class="card-body no-pad-top">
          <asp:GridView ID="gvInvoiceItems" runat="server" CssClass="pos-table" AutoGenerateColumns="false"
            OnRowCommand="gvInvoiceItems_RowCommand" OnRowDataBound="gvInvoiceItems_RowDataBound">
            <Columns>
              <asp:TemplateField HeaderText="#" ItemStyle-Width="40px" ItemStyle-CssClass="col-center">
                <ItemTemplate><%# Container.DataItemIndex + 1 %></ItemTemplate>
              </asp:TemplateField>
              <asp:BoundField DataField="ItemName" HeaderText="Item Name"/>
              <asp:BoundField DataField="ItemCode" HeaderText="Code" ItemStyle-Width="100px" ItemStyle-CssClass="col-mono"/>
              <asp:BoundField DataField="Quantity" HeaderText="Qty" ItemStyle-Width="60px" ItemStyle-CssClass="col-center" DataFormatString="{0:F2}"/>
              <asp:BoundField DataField="Price" HeaderText="Selling Price(₹)" ItemStyle-Width="95px" ItemStyle-CssClass="col-right" DataFormatString="{0:F2}"/>
              <asp:BoundField DataField="OfferPrice" HeaderText="Offer (₹)" Visible="false" ItemStyle-Width="90px" ItemStyle-CssClass="col-right col-offer" DataFormatString="{0:F2}"/>
              <asp:BoundField DataField="GSTAmount" HeaderText=" GSTAmount(₹)" ItemStyle-Width="85px" ItemStyle-CssClass="col-right" DataFormatString="{0:F2}"/>
              <asp:BoundField DataField="TotalAmount" HeaderText="Total (₹)" ItemStyle-Width="100px" ItemStyle-CssClass="col-right col-bold" DataFormatString="{0:F2}"/>
              <asp:TemplateField HeaderText="View" ItemStyle-Width="55px" ItemStyle-CssClass="col-center">
                <ItemTemplate>
                  <asp:LinkButton ID="btnView" runat="server" CommandName="ViewRow"
                    CommandArgument='<%# Eval("RowId") %>' CssClass="grid-btn view-btn" title="View Details">
                    <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/></svg>
                  </asp:LinkButton>
                </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="Edit" ItemStyle-Width="55px" ItemStyle-CssClass="col-center">
                <ItemTemplate>
                  <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditRow"
                    CommandArgument='<%# Eval("RowId") %>' CssClass="grid-btn edit-btn" title="Edit">
                    <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M11 4H4a2 2 0 00-2 2v14a2 2 0 002 2h14a2 2 0 002-2v-7"/><path d="M18.5 2.5a2.121 2.121 0 013 3L12 15l-4 1 1-4 9.5-9.5z"/></svg>
                  </asp:LinkButton>
                </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="Del" ItemStyle-Width="50px" ItemStyle-CssClass="col-center">
                <ItemTemplate>
                  <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteRow"
                    CommandArgument='<%# Eval("RowId") %>' CssClass="grid-btn del-btn"
                    OnClientClick="return confirm('Remove this item?');" title="Delete">
                    <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="3 6 5 6 21 6"/><path d="M19 6v14a2 2 0 01-2 2H7a2 2 0 01-2-2V6m3 0V4a1 1 0 011-1h4a1 1 0 011 1v2"/></svg>
                  </asp:LinkButton>
                </ItemTemplate>
              </asp:TemplateField>
            </Columns>
            <EmptyDataTemplate>
              <div class="empty-state">
                <div class="empty-anim">
                  <svg width="56" height="56" viewBox="0 0 24 24" fill="none" stroke="#c7d2da" stroke-width="1.2"><path d="M6 2L3 6v14a2 2 0 002 2h14a2 2 0 002-2V6l-3-4z"/><line x1="3" y1="6" x2="21" y2="6"/><path d="M16 10a4 4 0 01-8 0"/></svg>
                </div>
                <p>No items added yet</p>
                <span>Scan or search a product above to get started</span>
              </div>
            </EmptyDataTemplate>
          </asp:GridView>
        </div>
      </div>

      <!-- ROW 4: Summary + Payment + Actions -->
      <div class="pos-row pos-row-bottom">

        <!-- Bill Summary -->
        <div class="pos-card pos-card-summary">
          <div class="card-header-strip teal-strip">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="12" y1="1" x2="12" y2="23"/><path d="M17 5H9.5a3.5 3.5 0 000 7h5a3.5 3.5 0 010 7H6"/></svg>
            Bill Summary
          </div>
          <div class="card-body">
            <div class="summary-rows">
              <div class="summary-row">
                <span class="sum-label">Subtotal</span>
                <asp:Literal ID="litSubtotal" runat="server"><span class="sum-value" id="lblSubtotal">₹0.00</span></asp:Literal>
              </div>
              <div class="summary-row">
                <span class="sum-label">Total GST</span>
                <asp:Literal ID="litTotalGST" runat="server"><span class="sum-value" id="lblTotalGST">₹0.00</span></asp:Literal>
              </div>
              <div class="summary-row">
                <span class="sum-label">Discount</span>
                <asp:Literal ID="litDiscount" runat="server"><span class="sum-value sum-discount" id="lblTotalDiscount">-₹0.00</span></asp:Literal>
              </div>
              <div class="summary-row summary-total">
                <span class="sum-label">Net Amount</span>
                <asp:Literal ID="litNetAmount" runat="server"><span class="sum-value sum-net" id="lblNetAmount">₹0.00</span></asp:Literal>
              </div>
            </div>
            <asp:HiddenField ID="hdnNetAmount" runat="server"/>
          </div>
        </div>

        <!-- Payment -->
        <div class="pos-card pos-card-payment">
          <div class="card-header-strip red-strip">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="1" y="4" width="22" height="16" rx="2"/><line x1="1" y1="10" x2="23" y2="10"/></svg>
            Payment
          </div>
          <div class="card-body">

            <!-- Hidden server dropdown (synced by JS) -->
            <asp:DropDownList ID="ddlPaymentMode" runat="server" CssClass="field-select" Style="display:none;">
              <asp:ListItem Value="">Select</asp:ListItem>
              <asp:ListItem Value="Cash">Cash</asp:ListItem>
              <asp:ListItem Value="Card">Card</asp:ListItem>
              <asp:ListItem Value="Cheque">Cheque</asp:ListItem>
              <asp:ListItem Value="Bank Transfer">Bank Transfer</asp:ListItem>
              <asp:ListItem Value="UPI">UPI</asp:ListItem>
              <asp:ListItem Value="Split">Split</asp:ListItem>
            </asp:DropDownList>

            <!-- ── Split Payment Amounts ── -->
            <div class="split-pay-grid">

              <!-- UPI -->
              <div class="split-pay-card split-upi">
                <div class="split-pay-icon">
                  <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 2L2 7l10 5 10-5-10-5z"/><path d="M2 17l10 5 10-5"/><path d="M2 12l10 5 10-5"/></svg>
                </div>
                <div class="split-pay-label">UPI Amount</div>
                <asp:TextBox ID="txtUPIAmount" runat="server" CssClass="field-input split-pay-input field-money"
                  TextMode="Number" Placeholder="0.00" oninput="calcSplitTotal()"></asp:TextBox>
              </div>

              <!-- Card -->
              <div class="split-pay-card split-card">
                <div class="split-pay-icon">
                  <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="1" y="4" width="22" height="16" rx="2"/><line x1="1" y1="10" x2="23" y2="10"/></svg>
                </div>
                <div class="split-pay-label">Card Amount</div>
                <asp:TextBox ID="txtCardAmount" runat="server" CssClass="field-input split-pay-input field-money"
                  TextMode="Number" Placeholder="0.00" oninput="calcSplitTotal()"></asp:TextBox>
              </div>

              <!-- Cash -->
              <div class="split-pay-card split-cash">
                <div class="split-pay-icon">
                  <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="2" y="6" width="20" height="12" rx="2"/><circle cx="12" cy="12" r="2"/></svg>
                </div>
                <div class="split-pay-label">Cash Amount</div>
                <asp:TextBox ID="txtCashAmount" runat="server" CssClass="field-input split-pay-input field-money"
                  TextMode="Number" Placeholder="0.00" oninput="calcSplitTotal()"></asp:TextBox>
              </div>

            </div><!-- /split-pay-grid -->

            <!-- ── Totals Row ── -->
            <div class="pay-totals-grid">
              <div class="pay-total-box pay-total-paid">
                <div class="pay-total-label">Total Paid (₹)</div>
                <asp:TextBox ID="txtAmountPaid" runat="server" CssClass="field-input field-money pay-total-val" ReadOnly="true" Placeholder="0.00"></asp:TextBox>
              </div>
              <div class="pay-total-box pay-total-balance" id="balanceBox">
                <div class="pay-total-label">Balance / Change (₹)</div>
                <asp:TextBox ID="txtChange" runat="server" CssClass="field-input field-readonly field-money pay-total-val" ReadOnly="true" Placeholder="0.00"></asp:TextBox>
              </div>
            </div>

          </div>
        </div>

        <!-- Actions -->
        <div class="pos-card pos-card-actions">
          <div class="card-header-strip gray-strip">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><polyline points="12 8 12 12 14 14"/></svg>
            Actions
          </div>
          <div class="card-body action-buttons">
            <asp:Button ID="btnSaveInvoice" runat="server" Text="💾 Save Invoice" CssClass="action-btn action-save"
              OnClick="btnSaveInvoice_Click"/>
            <asp:Button ID="btnPrintInvoice" runat="server" Text="🖨️ Print Bill" CssClass="action-btn action-print"
              OnClick="btnPrintInvoice_Click"/>
            <asp:Button ID="btnClear" runat="server" Text="🗑️ Clear All" CssClass="action-btn action-clear"
              OnClick="btnClear_Click" CausesValidation="false"/>
          </div>
        </div>

      </div>
    </div><!-- /divInvoiceForm -->

    <!-- ═══ VIEW INVOICES ═══ -->
    <div class="pos-body" id="divViewInvoices" runat="server" visible="false">
      <div class="pos-card pos-card-full">
        <div class="card-header-strip blue-strip">
          <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 00-2 2v16a2 2 0 002 2h12a2 2 0 002-2V8z"/><polyline points="14 2 14 8 20 8"/></svg>
          Invoice History
          <div class="header-strip-right">
            <asp:TextBox ID="txtSearchInvoice" runat="server" CssClass="search-box" Placeholder="Search invoice or customer…"></asp:TextBox>
            <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="topbar-btn topbar-btn-primary" OnClick="btnSearch_Click"/>
            <asp:Button ID="btnBackToForm" runat="server" Text="← Back" CssClass="topbar-btn topbar-btn-secondary" OnClick="btnBackToForm_Click" CausesValidation="false"/>
          </div>
        </div>
        <div class="card-body no-pad-top">
          <asp:GridView ID="gvInvoices" runat="server" CssClass="pos-table" AutoGenerateColumns="false"
            OnRowCommand="gvInvoices_RowCommand">
            <Columns>
              <asp:BoundField DataField="InvoiceNumber" HeaderText="Invoice No." ItemStyle-CssClass="col-mono"/>
              <asp:BoundField DataField="InvoiceDate" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}"/>
              <asp:BoundField DataField="CustomerName" HeaderText="Customer"/>
              <asp:BoundField DataField="TotalAmount" HeaderText="Amount (₹)" DataFormatString="{0:N2}" />
              <asp:BoundField DataField="PaymentMode" HeaderText="Payment"/>
              <asp:TemplateField HeaderText="Print" ItemStyle-Width="80px" ItemStyle-CssClass="col-center">
                <ItemTemplate>
                  <asp:LinkButton ID="btnViewInv" runat="server" CommandName="ViewInvoice"
                    CommandArgument='<%# Eval("InvoiceNumber") %>' CssClass="grid-btn view-btn">
                    🖨️ Print
                  </asp:LinkButton>
                </ItemTemplate>
              </asp:TemplateField>
            </Columns>
            <EmptyDataTemplate>
              <div class="empty-state">
                <div class="empty-anim">
                  <svg width="56" height="56" viewBox="0 0 24 24" fill="none" stroke="#c7d2da" stroke-width="1.2"><path d="M14 2H6a2 2 0 00-2 2v16a2 2 0 002 2h12a2 2 0 002-2V8z"/><polyline points="14 2 14 8 20 8"/></svg>
                </div>
                <p>No invoices found</p>
                <span>Create a new invoice to get started</span>
              </div>
            </EmptyDataTemplate>
          </asp:GridView>
        </div>
      </div>
    </div>

  </div><!-- /pos-wrapper -->

  <!-- ═══ CUSTOMER MODAL ═══ -->
  <div id="customerModal" class="modal-overlay" style="display:none;">
    <div class="modal-box">
      <div class="modal-header">
        <div class="modal-title">
          <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
          Add New Customer
        </div>
        <button type="button" class="modal-close" onclick="closeCustomerModal()">✕</button>
      </div>
      <div class="modal-body">
        <div class="modal-grid">
          <div id="customerModalError" class="modal-error" style="display:none;"></div>
          <div class="field-group">
            <label class="field-label">Customer Name <span class="req">*</span></label>
            <input type="text" id="modalCustomerName" class="field-input" placeholder="Full name"/>
          </div>
          <div class="field-group">
            <label class="field-label">Phone Number</label>
            <input type="text" id="modalCustomerPhone" class="field-input field-mono" placeholder="10-digit number" maxlength="10"/>
          </div>
         
          <div class="field-group">
            <label class="field-label">Address</label>
            <input type="text" id="modalCustomerAddress" class="field-input" placeholder="Street / City"/>
          </div>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="modal-btn modal-btn-cancel" onclick="closeCustomerModal()">Cancel</button>
        <button type="button" class="modal-btn modal-btn-save" onclick="saveCustomerFromModal()">
          <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="20 6 9 17 4 12"/></svg>
          Save Customer
        </button>
      </div>
    </div>
    <!-- Hidden server controls -->
    <asp:HiddenField ID="hdnNewCustomerName" runat="server"/>
    <asp:HiddenField ID="hdnNewCustomerPhone" runat="server"/>
    <asp:HiddenField ID="hdnNewCustomerCode" runat="server"/>
    <asp:HiddenField ID="hdnNewCustomerAddress" runat="server"/>
    <asp:Button ID="btnSaveCustomer" runat="server" CssClass="btn-hidden" OnClick="btnSaveCustomer_Click" CausesValidation="false"/>
  </div>

  <!-- Toast -->
  <div id="posToast" class="pos-toast" style="opacity:0;pointer-events:none;"></div>

  <script>
      // Live clock
      function updateClock() {
          var now = new Date();
          var d = document.getElementById('currentDate'), t = document.getElementById('currentTime');
          if (d) d.textContent = now.toLocaleDateString('en-IN', { day: '2-digit', month: 'short', year: 'numeric' });
          if (t) t.textContent = now.toLocaleTimeString('en-IN', { hour: '2-digit', minute: '2-digit', second: '2-digit' });
      }
      updateClock(); setInterval(updateClock, 1000);

      // Payment mode is auto-set by calcSplitTotal()

      // Multi-row observer
      var multiObserver = new MutationObserver(function () {
          var rows = document.querySelectorAll('.qty-row');
          var footer = document.getElementById('multiItemFooter');
          var header = document.getElementById('qtyRowHeader');
          if (footer) footer.style.display = rows.length > 0 ? 'flex' : 'none';
          if (header) header.style.display = rows.length > 0 ? 'grid' : 'none';
      });
      var mc = document.getElementById('multiItemRows');
      if (mc) multiObserver.observe(mc, { childList: true });

      // Item count badge
      (function updateBadge() {
          var g = document.querySelector('.pos-table');
          var b = document.getElementById('itemCountBadge');
          if (!b) return;
          if (!g) { b.textContent = '0 items'; return; }
          var rows = g.querySelectorAll('tbody tr');
          b.textContent = rows.length + ' item' + (rows.length !== 1 ? 's' : '');
      })();
  </script>

  <style>
    /* ═══ KIRANA MART THEME — FONTS & RESET ═══ */
    @import url('https://fonts.googleapis.com/css2?family=Teko:wght@400;500;600;700&family=Source+Sans+3:wght@400;600;700;900&family=Roboto+Mono:wght@400;600;700&display=swap');

    :root {
      /* Brand palette – saffron orange + deep teal like Baba Kirana Mart */
      --pos-blue:       #0e6e8c;
      --pos-blue-lt:    #e0f4f8;
      --pos-green:      #1a7a3e;
      --pos-green-lt:   #d4f4e2;
      --pos-orange:     #d45f00;
      --pos-orange-lt:  #fff0e0;
      --pos-purple:     #6b21a8;
      --pos-purple-lt:  #ede9fe;
      --pos-teal:       #0e6e8c;
      --pos-teal-lt:    #e0f4f8;
      --pos-red:        #b91c1c;
      --pos-red-lt:     #fde8e8;
      --pos-gray:       #1e293b;
      --pos-offer:      #d45f00;
      --pos-offer-lt:   #fff0e0;
      --pos-bg:         #dde6ed;
      --card-bg:        #f5f8fa;
      --border:         #b0c4d4;
      --text:           #0f172a;
      --text-muted:     #476070;
      --radius:         6px;
      --shadow:         0 2px 8px rgba(0,40,80,0.10);
      --shadow-md:      0 4px 18px rgba(0,40,80,0.15);
      /* Kirana specific */
      --km-header:      #00425a;
      --km-header2:     #005f80;
      --km-accent:      #e87722;
      --km-accent2:     #f59e0b;
      --km-navy:        #0c2340;
      --km-row-alt:     #eaf2f8;
      --km-grid-head:   #1e4976;
    }
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

    /* ═══ WRAPPER ═══ */
    .pos-wrapper {
      background: var(--pos-bg);
      min-height: 100vh;
      font-family: 'Source Sans 3', 'Segoe UI', sans-serif;
      font-size: 13px;
      color: var(--text);
    }

    /* ═══ TOP BAR — deep teal like Kirana Mart ═══ */
    .pos-topbar {
      display: flex; align-items: center; justify-content: space-between;
      background: linear-gradient(90deg, var(--km-navy) 0%, var(--km-header) 55%, var(--km-header2) 100%);
      padding: 0 20px; height: 58px;
      box-shadow: 0 3px 14px rgba(0,30,60,0.45);
      position: sticky; top: 0; z-index: 100;
      border-bottom: 3px solid var(--km-accent);
    }
    .pos-brand { display: flex; align-items: center; gap: 10px; }
    .brand-icon {
      width: 38px; height: 38px; background: var(--km-accent);
      border-radius: 7px; display: flex; align-items: center; justify-content: center;
      box-shadow: 0 2px 8px rgba(232,119,34,0.5);
    }
    @keyframes pulse { 0%,100%{box-shadow:0 0 0 0 rgba(232,119,34,0.4);} 50%{box-shadow:0 0 0 8px rgba(232,119,34,0);} }
    .brand-name { display: block; font-family: 'Teko', sans-serif; font-size: 26px; font-weight: 700; color: #fff; letter-spacing: 1px; line-height: 1; text-transform: uppercase; }
    .brand-sub  { display: block; font-size: 10px; color: var(--km-accent2); font-weight: 700; letter-spacing: 1.5px; text-transform: uppercase; }
    .pos-topbar-center { flex: 1; display: flex; justify-content: center; }
    .clock-display {
      background: rgba(255,255,255,0.08); border-radius: 5px;
      padding: 5px 14px; color: rgba(255,255,255,0.9); font-size: 12px; font-weight: 700;
      display: flex; align-items: center; gap: 8px; border: 1px solid rgba(255,255,255,0.12);
    }
    .clock-sep { opacity: 0.4; }
    .clock-time { font-family: 'Roboto Mono', monospace; font-size: 13px; color: var(--km-accent2); font-weight: 600; }
    .pos-topbar-right { display: flex; align-items: center; gap: 8px; }
    .topbar-btn {
      padding: 7px 16px; border: none; border-radius: 5px;
      font-size: 12px; font-weight: 700; cursor: pointer;
      transition: all 0.15s; font-family: 'Source Sans 3', sans-serif; letter-spacing: 0.3px;
    }
    .topbar-btn-primary { background: var(--km-accent); color: #fff; box-shadow: 0 2px 6px rgba(232,119,34,0.4); }
    .topbar-btn-primary:hover { background: #c96010; transform: translateY(-1px); }
    .topbar-btn-secondary { background: rgba(255,255,255,0.10); color: #fff; border: 1.5px solid rgba(255,255,255,0.25); }
    .topbar-btn-secondary:hover { background: rgba(255,255,255,0.20); }

    /* ═══ MESSAGE BAR ═══ */
    .msg-bar { padding: 8px 18px; }

    /* ═══ BODY ═══ */
    .pos-body { padding: 14px 18px; display: flex; flex-direction: column; gap: 12px; }

    /* ═══ ROW ═══ */
    .pos-row { display: flex; gap: 12px; align-items: flex-start; }
    .pos-row-bottom { align-items: stretch; }

    /* ═══ CARD ═══ */
    .pos-card {
      background: var(--card-bg); border-radius: var(--radius);
      box-shadow: var(--shadow); border: 1.5px solid var(--border);
      overflow: hidden;
      animation: cardIn 0.25s ease both;
    }
    @keyframes cardIn { from{opacity:0;transform:translateY(6px);} to{opacity:1;transform:translateY(0);} }
    .pos-card-invoice  { flex: 2; min-width: 360px; }
    .pos-card-customer { flex: 1; min-width: 240px; }
    .pos-card-full     { width: 100%; }
    .pos-card-summary  { flex: 1.4; }
    .pos-card-payment  { flex: 2; }
    .pos-card-actions  { flex: 1; min-width: 160px; }

    /* ═══ CARD HEADER STRIPS — Kirana Mart style ═══ */
    .card-header-strip {
      display: flex; align-items: center; gap: 7px;
      padding: 9px 14px; font-family: 'Teko', sans-serif; font-size: 16px; font-weight: 600;
      letter-spacing: 1px; text-transform: uppercase; color: #fff;
    }
    .card-header-strip svg { opacity: 0.9; flex-shrink: 0; }
    .blue-strip   { background: linear-gradient(90deg, #005f80, #0e8aad); border-left: 4px solid var(--km-accent); }
    .green-strip  { background: linear-gradient(90deg, #1a5c30, #237a42); border-left: 4px solid #4ade80; }
    .orange-strip { background: linear-gradient(90deg, #a34500, var(--km-accent)); border-left: 4px solid var(--km-accent2); }
    .purple-strip { background: linear-gradient(90deg, #3b0764, #6b21a8); border-left: 4px solid #c084fc; }
    .teal-strip   { background: linear-gradient(90deg, #004d66, #0077a0); border-left: 4px solid #22d3ee; }
    .red-strip    { background: linear-gradient(90deg, #7f1d1d, #b91c1c); border-left: 4px solid #f87171; }
    .gray-strip   { background: linear-gradient(90deg, #0c2340, #1e3a5f); border-left: 4px solid var(--km-accent2); }
    .strip-badge {
      margin-left: auto; background: rgba(255,255,255,0.18);
      border-radius: 4px; padding: 2px 10px; font-size: 10px; font-weight: 700; letter-spacing: 0.8px;
      font-family: 'Source Sans 3', sans-serif;
    }
    .item-count-badge {
      margin-left: auto; background: var(--km-accent);
      border-radius: 4px; padding: 2px 10px; font-size: 11px; font-weight: 700;
      font-family: 'Source Sans 3', sans-serif;
    }
    .header-strip-right { margin-left: auto; display: flex; align-items: center; gap: 8px; }

    /* ═══ CARD BODY ═══ */
    .card-body { padding: 12px; }
    .no-pad-top { padding-top: 0; }

    /* ═══ FIELDS ═══ */
    .field-group { display: flex; flex-direction: column; gap: 3px; }
    .field-label { font-size: 10px; font-weight: 700; color: var(--text-muted); text-transform: uppercase; letter-spacing: 0.6px; display: flex; align-items: center; gap: 4px; font-family: 'Source Sans 3', sans-serif; }
    .req { color: var(--pos-red); }
    .field-input, .field-select {
      width: 100%; padding: 7px 10px;
      border: 1.5px solid #a8bfcc; border-radius: 4px;
      font-size: 12.5px; font-weight: 600; color: var(--text);
      background: #fff; transition: border-color 0.15s, box-shadow 0.15s;
      font-family: 'Source Sans 3', sans-serif;
    }
    .field-input:focus, .field-select:focus {
      outline: none; border-color: var(--km-header);
      box-shadow: 0 0 0 3px rgba(14,110,140,0.14);
    }
    .field-readonly { background: #eef3f6; color: #476070; cursor: not-allowed; }
    .field-highlight { background: #e0f4f8; border-color: #60b8d4; color: var(--km-header); font-family: 'Roboto Mono',monospace; font-size: 13px; font-weight: 700; }
    .field-mono { font-family: 'Roboto Mono',monospace; }
    .field-number { text-align: center; }
    .field-total { background: #d4f4e2; border-color: #6ee097; color: var(--pos-green); font-weight: 800; font-size: 13px; font-family: 'Roboto Mono',monospace; }
    .field-money { font-family: 'Roboto Mono',monospace; font-size: 14px; font-weight: 700; text-align: right; }
    .field-offer { background: #fff0e0; border-color: #f4a55a; color: var(--km-accent); font-weight: 800; }
    .offer-badge {
      font-size: 9px; background: var(--km-accent); color: #fff;
      border-radius: 3px; padding: 1px 5px; letter-spacing: 0.5px;
    }
    .val-error { font-size: 11px; color: var(--pos-red); font-weight: 600; margin-top: 2px; }

    /* ═══ GRID LAYOUTS ═══ */
    .field-row-3 { display: grid; grid-template-columns: repeat(3,1fr); gap: 10px; }
    .field-row-2 { display: grid; grid-template-columns: repeat(2,1fr); gap: 10px; }
    .item-fields-grid { display: grid; grid-template-columns: 2fr 70px 110px 110px 80px 70px 80px 110px 130px; gap: 8px; margin-bottom: 12px; }
    .field-action { justify-content: flex-end; }

    /* ═══ CUSTOMER CHIP ═══ */
    .customer-chip {
      align-items: center; gap: 8px; padding: 7px 11px;
      background: #d4f4e2; border: 1.5px solid #6ee097;
      border-radius: 5px; font-size: 12px; font-weight: 700; color: var(--pos-green);
      animation: chipIn 0.2s ease;
    }
    @keyframes chipIn { from{opacity:0;transform:scale(0.95);} to{opacity:1;transform:scale(1);} }
    .chip-icon { font-size: 14px; }
    .chip-phone { font-family: 'Roboto Mono',monospace; font-size: 11px; color: var(--text-muted); font-weight: 600; }
    .add-customer-btn {
      margin-left: auto; background: rgba(255,255,255,0.20);
      border: 1.5px solid rgba(255,255,255,0.4); border-radius: 4px;
      padding: 3px 10px; font-size: 11px; font-weight: 700; color: #fff;
      cursor: pointer; transition: all 0.15s; font-family: 'Source Sans 3', sans-serif;
    }
    .add-customer-btn:hover { background: rgba(255,255,255,0.35); }

    /* ═══ BARCODE ROW ═══ */
    .barcode-row { display: flex; align-items: flex-end; gap: 8px; margin-bottom: 12px; }
    .barcode-field { flex: 1; }
    .barcode-input-wrap { position: relative; }
    .barcode-icon { position: absolute; left: 9px; top: 50%; transform: translateY(-50%); color: var(--text-muted); pointer-events: none; }
    .barcode-txt { padding-left: 32px !important; }
    .barcode-search-btn {
      padding: 7px 16px; background: linear-gradient(135deg, var(--km-accent), var(--km-accent2));
      color: #fff; border: none; border-radius: 5px; font-size: 12.5px; font-weight: 700;
      cursor: pointer; white-space: nowrap; transition: all 0.15s; font-family: 'Source Sans 3', sans-serif;
      box-shadow: 0 2px 7px rgba(212,95,0,0.35);
    }
    .barcode-search-btn:hover { transform: translateY(-1px); box-shadow: 0 4px 12px rgba(212,95,0,0.45); }

    /* ═══ ADD ITEM BUTTON ═══ */
    .add-item-btn {
      width: 100%; padding: 9px; background: linear-gradient(135deg, #1a5c30, #1a7a3e);
      color: #fff; border: none; border-radius: 5px; font-size: 13px; font-weight: 700;
      cursor: pointer; transition: all 0.15s; font-family: 'Source Sans 3', sans-serif;
      box-shadow: 0 2px 7px rgba(26,90,48,0.35);
    }
    .add-item-btn:hover { transform: translateY(-1px); box-shadow: 0 4px 12px rgba(26,90,48,0.45); }

    /* ═══ MULTI-ITEM SECTION ═══ */
    .multi-item-section {
      border: 2px dashed #b0c4d4; border-radius: 6px;
      padding: 12px; margin-bottom: 12px; background: #f0f6f9;
      transition: border-color 0.2s;
    }
    .multi-item-section:focus-within { border-color: #60b8d4; }
    .multi-item-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 8px; }
    .multi-item-title { font-size: 11px; font-weight: 700; color: var(--text-muted); text-transform: uppercase; letter-spacing: 0.6px; display: flex; align-items: center; gap: 6px; font-family: 'Source Sans 3', sans-serif; }
    .multi-add-row-btn {
      padding: 4px 12px; background: var(--km-header); color: #fff;
      border: none; border-radius: 4px; font-size: 11.5px; font-weight: 700; cursor: pointer;
      transition: all 0.15s; font-family: inherit;
    }
    .multi-add-row-btn:hover { background: #1648c0; transform: translateY(-1px); }

    /* Qty row header */
    .qty-row-header {
      display: grid;
      grid-template-columns: 130px 1fr 70px 90px 90px 90px 32px;
      gap: 6px; padding: 4px 0; margin-bottom: 4px;
      font-size: 10px; font-weight: 800; color: var(--text-muted);
      text-transform: uppercase; letter-spacing: 0.4px;
    }

    .multi-item-rows { display: flex; flex-direction: column; gap: 5px; }
    .qty-row {
      display: grid;
      grid-template-columns: 130px 1fr 70px 90px 90px 90px 32px;
      gap: 5px; align-items: center;
    }
    @keyframes rowSlideIn { from{opacity:0;transform:translateX(-10px);} to{opacity:1;transform:translateX(0);} }
    @keyframes rowSlideOut { from{opacity:1;transform:translateX(0);} to{opacity:0;transform:translateX(10px);} }
    .qi-del-btn {
      width: 26px; height: 26px; background: var(--pos-red-lt); color: var(--pos-red);
      border: 1px solid #fca5a5; border-radius: 4px; cursor: pointer;
      font-size: 11px; display: flex; align-items: center; justify-content: center;
      transition: all 0.15s;
    }
    .qi-del-btn:hover { background: var(--pos-red); color: #fff; }
    .multi-item-footer { display: flex; justify-content: flex-end; margin-top: 8px; }
    .multi-commit-btn {
      padding: 7px 18px; background: linear-gradient(135deg, var(--km-header), var(--km-header2));
      color: #fff; border: none; border-radius: 5px; font-size: 12.5px; font-weight: 700;
      cursor: pointer; transition: all 0.15s; font-family: 'Source Sans 3', sans-serif;
      box-shadow: 0 2px 7px rgba(14,110,140,0.3);
    }
    .multi-commit-btn:hover { transform: translateY(-1px); box-shadow: 0 4px 12px rgba(14,110,140,0.4); }

    /* ═══ QUICK SELECT BAR ═══ */
    .quick-select-bar {
      border: 1.5px solid #b0c4d4; border-radius: 6px;
      padding: 12px; background: linear-gradient(135deg, #e8f3f8, #dde6ed);
    }
    .quick-select-label {
      font-size: 11px; font-weight: 700; text-transform: uppercase; color: var(--km-header);
      letter-spacing: 0.8px; display: flex; align-items: center; gap: 6px; margin-bottom: 8px;
      font-family: 'Source Sans 3', sans-serif;
    }
    .quick-select-fields { display: flex; gap: 12px; flex-wrap: wrap; }
    .quick-field { display: flex; flex-direction: column; gap: 4px; flex: 1; min-width: 220px; }
    .quick-field-label { font-size: 10px; font-weight: 700; color: var(--text-muted); text-transform: uppercase; letter-spacing: 0.6px; font-family: 'Source Sans 3', sans-serif; }
    .quick-field-row { display: flex; gap: 5px; align-items: center; }
    .quick-add-btn {
      padding: 7px 12px; background: var(--km-header); color: #fff;
      border: none; border-radius: 4px; font-size: 12px; font-weight: 700;
      cursor: pointer; white-space: nowrap; transition: all 0.15s; font-family: 'Source Sans 3', sans-serif;
    }
    .quick-add-btn:hover { background: #004d66; transform: translateY(-1px); }
    .combo-field-wide { flex: 2; min-width: 400px; }

    /* ── Dual-list picker ── */
    .combo-dual-picker {
      display: flex; align-items: stretch; gap: 5px;
      background: #fff; border: 1.5px solid #b0c4d4;
      border-radius: 5px; padding: 8px; box-shadow: 0 1px 4px rgba(0,30,60,0.07);
    }
    .combo-list-wrap { display: flex; flex-direction: column; gap: 3px; flex: 1; }
    .combo-list-label {
      font-size: 10px; font-weight: 700; text-transform: uppercase;
      letter-spacing: 0.6px; color: var(--km-header); padding: 0 2px;
      font-family: 'Source Sans 3', sans-serif;
    }
    .combo-listbox {
      flex: 1; border: 1.5px solid #b0c4d4; border-radius: 4px;
      padding: 3px; font-size: 12.5px; font-weight: 600; color: var(--text);
      background: #f0f6f9; min-height: 85px; outline: none;
      font-family: 'Source Sans 3', sans-serif; cursor: pointer;
    }
    .combo-listbox:focus { border-color: var(--km-header); box-shadow: 0 0 0 3px rgba(14,110,140,0.12); }
    .combo-listbox option { padding: 4px 7px; border-radius: 3px; }
    .combo-listbox option:checked { background: #d0eaf4; color: var(--km-header); }
    .combo-listbox-selected { background: #d4f4e2; border-color: #6ee097; }
    .combo-listbox-selected option:checked { background: #b6eecf; color: var(--pos-green); }

    .combo-arrow-col {
      display: flex; flex-direction: column; justify-content: center; gap: 4px;
      padding: 0 2px;
    }
    .combo-arrow-btn {
      width: 26px; height: 26px; border-radius: 4px; border: 1.5px solid #b0c4d4;
      background: #eaf2f8; color: var(--text-muted); font-size: 15px; font-weight: 700;
      cursor: pointer; display: flex; align-items: center; justify-content: center;
      transition: all 0.15s; line-height: 1; font-family: inherit; padding: 0;
    }
    .combo-arrow-right, .combo-arrow-all  { border-color: #60b8d4; background: #d0eaf4; color: var(--km-header); }
    .combo-arrow-right:hover, .combo-arrow-all:hover { background: var(--km-header); color: #fff; }
    .combo-arrow-left, .combo-arrow-none  { border-color: #f4a55a; background: #fff0e0; color: var(--km-accent); }
    .combo-arrow-left:hover, .combo-arrow-none:hover { background: var(--km-accent); color: #fff; }

    .combo-add-col {
      display: flex; align-items: center; padding-left: 3px;
    }
    .combo-add-final-btn {
      padding: 9px 11px; background: linear-gradient(135deg, #1a5c30, #1a7a3e);
      color: #fff; border: none; border-radius: 5px;
      font-size: 11.5px; font-weight: 700; cursor: pointer;
      display: flex; flex-direction: column; align-items: center; gap: 3px;
      line-height: 1.3; transition: all 0.15s; font-family: 'Source Sans 3', sans-serif;
      box-shadow: 0 2px 7px rgba(26,90,48,0.28); white-space: nowrap;
    }
    .combo-add-final-btn:hover { transform: translateY(-1px); box-shadow: 0 4px 12px rgba(26,90,48,0.4); }

    /* ═══ TABLE — Kirana Mart dark header style ═══ */
    .pos-table { width: 100%; border-collapse: collapse; font-size: 12.5px; font-family: 'Source Sans 3', sans-serif; }
    .pos-table th {
      background: var(--km-grid-head); padding: 9px 11px;
      font-size: 11px; font-weight: 700; text-transform: uppercase;
      letter-spacing: 0.5px; color: #e0f0ff; border-bottom: 2px solid #0c2340;
      white-space: nowrap; text-align: left; font-family: 'Source Sans 3', sans-serif;
    }
    .pos-table td {
      padding: 8px 11px; border-bottom: 1px solid #d6e6f0;
      vertical-align: middle; color: var(--text);
    }
    .pos-table tbody tr:nth-child(even) td { background: var(--km-row-alt); }
    .pos-table tbody tr:hover td { background: #cce4f0; }
    .pos-table tr:last-child td { border-bottom: none; }
    .col-center { text-align: center !important; }
    .col-right  { text-align: right !important; }
    .col-bold   { font-weight: 800; color: var(--km-navy); font-family: 'Roboto Mono', monospace; }
    .col-mono   { font-family: 'Roboto Mono',monospace; font-size: 11.5px; }
    .col-offer  { color: var(--km-accent); font-weight: 700; }

    /* Grid action buttons */
    .grid-btn {
      display: inline-flex; align-items: center; justify-content: center; gap: 3px;
      width: 28px; height: 28px; border-radius: 4px; border: 1.5px solid transparent;
      cursor: pointer; transition: all 0.15s; font-size: 11px; font-weight: 700; text-decoration: none;
    }
    .view-btn { background: #d0eaf4; color: var(--km-header); border-color: #60b8d4; }
    .view-btn:hover { background: var(--km-header); color: #fff; }
    .edit-btn { background: #fff0e0; color: var(--km-accent); border-color: #f4a55a; }
    .edit-btn:hover { background: var(--km-accent); color: #fff; }
    .del-btn  { background: var(--pos-red-lt); color: var(--pos-red); border-color: #fca5a5; }
    .del-btn:hover { background: var(--pos-red); color: #fff; }

    /* ═══ EMPTY STATE ═══ */
    .empty-state { text-align: center; padding: 40px 20px; color: var(--text-muted); }
    .empty-anim { margin-bottom: 14px; animation: floatUp 3s ease-in-out infinite; }
    @keyframes floatUp { 0%,100%{transform:translateY(0);} 50%{transform:translateY(-8px);} }
    .empty-state p { font-size: 14px; font-weight: 700; margin-bottom: 4px; color: #7090a0; }
    .empty-state span { font-size: 12px; }

    /* ═══ SUMMARY — Kirana Mart right-side totals ═══ */
    .summary-rows { display: flex; flex-direction: column; gap: 0; }
    .summary-row {
      display: flex; justify-content: space-between; align-items: center;
      padding: 7px 10px; border-bottom: 1px solid #d0e4f0;
      background: #fff;
    }
    .summary-row:nth-child(even) { background: var(--km-row-alt); }
    .summary-total {
      border-top: 2px solid var(--km-grid-head); border-bottom: none;
      padding: 10px 10px; margin-top: 2px;
      background: var(--km-navy) !important; border-radius: 4px;
    }
    .sum-label { font-size: 11px; font-weight: 700; color: var(--text-muted); text-transform: uppercase; letter-spacing: 0.5px; font-family: 'Source Sans 3', sans-serif; }
    .summary-total .sum-label { color: rgba(255,255,255,0.7); }
    .sum-value { font-size: 14px; font-weight: 700; color: var(--km-header); font-variant-numeric: tabular-nums; font-family: 'Roboto Mono',monospace; }
    .sum-discount { color: var(--pos-red); }
    .sum-net { font-size: 22px; font-weight: 700; color: #7ef7b0; font-family: 'Roboto Mono', monospace; }

    /* ═══ PAYMENT ═══ */
    .payment-modes { display: flex; gap: 7px; flex-wrap: wrap; margin-bottom: 12px; }
    .pay-mode-pill {
      display: flex; align-items: center; gap: 5px;
      padding: 6px 13px; border-radius: 4px; border: 1.5px solid #b0c4d4;
      cursor: pointer; font-size: 12px; font-weight: 700; color: var(--text-muted);
      transition: all 0.15s; background: #eef3f6; user-select: none;
      font-family: 'Source Sans 3', sans-serif;
    }
    .pay-mode-pill input { display: none; }
    .pay-mode-pill:has(input:checked) { border-color: var(--km-accent); background: #fff0e0; color: var(--km-accent); }
    .pay-mode-pill:hover { border-color: #60b8d4; background: #d0eaf4; }
    .payment-fields { display: grid; grid-template-columns: 1fr 1fr; gap: 9px; }

    /* ═══ ACTION BUTTONS ═══ */
    .action-buttons { display: flex; flex-direction: column; gap: 8px; }
    .action-btn {
      padding: 11px 14px; border: none; border-radius: 5px;
      font-size: 13px; font-weight: 700; cursor: pointer; width: 100%;
      transition: all 0.15s; font-family: 'Source Sans 3', sans-serif; letter-spacing: 0.2px;
    }
    .action-save  { background: linear-gradient(135deg, #1a5c30, #1a7a3e); color:#fff; box-shadow:0 2px 8px rgba(26,90,48,0.35); }
    .action-save:hover  { transform:translateY(-1px); box-shadow:0 4px 12px rgba(26,90,48,0.45); }
    .action-print { background: linear-gradient(135deg, var(--km-header), var(--km-header2)); color:#fff; box-shadow:0 2px 8px rgba(14,110,140,0.35); }
    .action-print:hover { transform:translateY(-1px); box-shadow:0 4px 12px rgba(14,110,140,0.45); }
    .action-clear { background:#eef3f6; color:#476070; border:1.5px solid #b0c4d4; }
    .action-clear:hover { background:#fee2e2; color:var(--pos-red); border-color:#fca5a5; }

    /* ═══ ALERTS ═══ */
    .pos-alert { padding:10px 14px; border-radius:5px; font-size:13px; font-weight:600; border-left:4px solid #888; background:#f8f9fa; font-family: 'Source Sans 3', sans-serif; }
    .pos-alert-success { border-left-color:var(--pos-green); background:var(--pos-green-lt); color:var(--pos-green); }
    .pos-alert-error   { border-left-color:var(--pos-red);   background:var(--pos-red-lt);   color:var(--pos-red); }
    .pos-alert-warning { border-left-color:var(--km-accent); background:#fff0e0;              color:var(--km-accent); }
    .pos-alert-info    { border-left-color:var(--km-header); background:var(--pos-blue-lt);   color:var(--km-header); }

    .pos-toast {
      position:fixed; bottom:24px; left:50%; transform:translateX(-50%);
      padding:9px 24px; border-radius:5px; font-size:13px; font-weight:700;
      z-index:9999; box-shadow:0 4px 18px rgba(0,0,0,0.22);
      transition:opacity 0.4s ease; pointer-events:none; font-family: 'Source Sans 3',sans-serif;
    }
    .pos-toast.success { background:#1a7a3e; color:#fff; }
    .pos-toast.warning { background:var(--km-accent); color:#fff; }
    .pos-toast.error   { background:#b91c1c; color:#fff; }
    .pos-toast.info    { background:var(--km-header); color:#fff; }

    /* ═══ SEARCH BOX ═══ */
    .search-box {
      padding:6px 11px; border:1.5px solid rgba(255,255,255,0.25); border-radius:4px;
      font-size:12.5px; background:rgba(255,255,255,0.12); color:#fff; width:220px;
      font-family:'Source Sans 3',sans-serif;
    }
    .search-box::placeholder { color:rgba(255,255,255,0.55); }
    .search-box:focus { outline:none; background:rgba(255,255,255,0.22); }

    /* ═══ SPLIT PAYMENT ═══ */
    .split-pay-grid {
      display: grid; grid-template-columns: repeat(3,1fr); gap: 10px; margin-bottom: 12px;
    }
    .split-pay-card {
      border-radius: 8px; padding: 10px 10px 8px;
      border: 2px solid #d0e4f0; background: #f8fbfd;
      display: flex; flex-direction: column; align-items: center; gap: 5px;
      transition: border-color 0.15s, box-shadow 0.15s;
    }
    .split-pay-card:focus-within {
      box-shadow: 0 0 0 3px rgba(14,110,140,0.18);
    }
    .split-upi  { border-color: #7c3aed; background: #f5f0ff; }
    .split-upi:focus-within  { border-color: #7c3aed; box-shadow: 0 0 0 3px rgba(124,58,237,0.15); }
    .split-card { border-color: #0e6e8c; background: #edf7fb; }
    .split-card:focus-within { border-color: #0e6e8c; box-shadow: 0 0 0 3px rgba(14,110,140,0.15); }
    .split-cash { border-color: #1a7a3e; background: #e8faf0; }
    .split-cash:focus-within { border-color: #1a7a3e; box-shadow: 0 0 0 3px rgba(26,122,62,0.15); }
    .split-pay-icon { opacity: 0.6; }
    .split-upi  .split-pay-icon { color: #7c3aed; opacity: 1; }
    .split-card .split-pay-icon { color: #0e6e8c; opacity: 1; }
    .split-cash .split-pay-icon { color: #1a7a3e; opacity: 1; }
    .split-pay-label {
      font-size: 10px; font-weight: 800; text-transform: uppercase; letter-spacing: 0.6px;
      font-family: 'Source Sans 3', sans-serif; color: var(--text-muted);
    }
    .split-upi  .split-pay-label { color: #7c3aed; }
    .split-card .split-pay-label { color: #0e6e8c; }
    .split-cash .split-pay-label { color: #1a7a3e; }
    .split-pay-input {
      width: 100%; text-align: center; font-size: 15px; font-weight: 700;
      font-family: 'Roboto Mono', monospace; border-radius: 5px;
    }
    .pay-totals-grid {
      display: grid; grid-template-columns: 1fr 1fr; gap: 10px;
    }
    .pay-total-box {
      border-radius: 7px; padding: 9px 12px; border: 2px solid #b0c4d4;
      background: #f5f8fa;
    }
    .pay-total-label {
      font-size: 10px; font-weight: 800; text-transform: uppercase; letter-spacing: 0.5px;
      color: var(--text-muted); font-family: 'Source Sans 3', sans-serif; margin-bottom: 4px;
    }
    .pay-total-val {
      width: 100%; font-size: 16px; font-weight: 700; font-family: 'Roboto Mono', monospace;
      text-align: right; background: transparent !important; border: none !important;
      padding: 0 !important; color: var(--km-navy);
    }
    .pay-total-paid  { border-color: var(--km-accent); background: #fff4ec; }
    .pay-total-paid  .pay-total-label { color: var(--km-accent); }
    .pay-total-balance { border-color: #1a7a3e; background: #e6faf0; transition: background 0.2s, border-color 0.2s; }
    .pay-total-balance .pay-total-label { color: #1a7a3e; }
    @media (max-width:900px) {
      .split-pay-grid { grid-template-columns: 1fr; }
      .pay-totals-grid { grid-template-columns: 1fr; }
    }

    /* ═══ EDITABLE PRICE FIELDS ═══ */
    .field-price-editable {
      border-color: #b0c4d4;
      background: #fff;
      transition: border-color 0.2s, background 0.2s, box-shadow 0.2s;
    }
    .field-price-editable:focus {
      border-color: #e67e00 !important;
      background: #fff9f0 !important;
      box-shadow: 0 0 0 3px rgba(230,126,0,0.15) !important;
    }

    /* ═══ HIDDEN CONTROLS ═══ */
    .btn-hidden { display:none !important; }

    /* ═══ CUSTOMER MODAL ═══ */
    .modal-overlay {
      position:fixed; inset:0; background:rgba(10,30,60,0.6); z-index:1000;
      display:flex; align-items:center; justify-content:center; padding:20px;
      animation:fadeIn 0.2s ease; backdrop-filter:blur(4px);
    }
    @keyframes fadeIn { from{opacity:0;} to{opacity:1;} }
    .modal-box {
      background:#fff; border-radius:8px; box-shadow:0 20px 50px rgba(0,0,0,0.3);
      width:100%; max-width:480px; animation:slideUp 0.2s ease; overflow:hidden;
      border-top: 4px solid var(--km-accent);
    }
    @keyframes slideUp { from{opacity:0;transform:translateY(20px);} to{opacity:1;transform:translateY(0);} }
    .modal-header {
      display:flex; align-items:center; justify-content:space-between; padding:13px 18px;
      background: linear-gradient(90deg, var(--km-navy), var(--km-header)); border-bottom:1px solid #b0c4d4;
    }
    .modal-title { display:flex; align-items:center; gap:8px; font-family:'Teko',sans-serif; font-size:20px; font-weight:600; color:#fff; letter-spacing:1px; }
    .modal-close { background:rgba(255,255,255,0.15); border:1px solid rgba(255,255,255,0.3); font-size:16px; color:#fff; cursor:pointer; width:28px; height:28px; display:flex; align-items:center; justify-content:center; border-radius:4px; }
    .modal-close:hover { background:var(--pos-red); border-color:var(--pos-red); }
    .modal-body { padding:16px 18px; }
    .modal-grid { display:grid; grid-template-columns:1fr 1fr; gap:12px; }
    .modal-error { grid-column:span 2; margin-bottom:4px; padding:7px 11px; border-radius:4px; background:var(--pos-red-lt); color:var(--pos-red); font-size:12.5px; font-weight:700; border-left:3px solid var(--pos-red); }
    .modal-footer { display:flex; justify-content:flex-end; gap:8px; padding:12px 18px; border-top:1px solid var(--border); background:#f5f8fa; }
    .modal-btn { padding:8px 18px; border:none; border-radius:4px; font-size:12.5px; font-weight:700; cursor:pointer; display:flex; align-items:center; gap:5px; font-family:'Source Sans 3',sans-serif; }
    .modal-btn-cancel { background:#eef3f6; color:var(--text-muted); border:1px solid #b0c4d4; }
    .modal-btn-cancel:hover { background:#dde6ed; }
    .modal-btn-save { background:var(--km-accent); color:#fff; }
    .modal-btn-save:hover { background:#b85000; }

    /* ═══ RESPONSIVE ═══ */
    @media (max-width:1300px) {
      .item-fields-grid { grid-template-columns: 2fr 70px 100px 100px 80px 70px 80px 1fr; }
    }
    @media (max-width:1000px) {
      .item-fields-grid { grid-template-columns: repeat(4,1fr); }
      .field-action { grid-column:span 2; }
    }
    @media (max-width:900px) {
      .pos-row { flex-direction:column; }
      .pos-card-invoice,.pos-card-customer,.pos-card-summary,.pos-card-payment,.pos-card-actions { flex:none; width:100%; min-width:unset; }
      .field-row-3 { grid-template-columns: repeat(2,1fr); }
      .item-fields-grid { grid-template-columns: repeat(2,1fr); }
      .payment-fields { grid-template-columns:1fr; }
      .action-buttons { flex-direction:row; flex-wrap:wrap; }
      .action-btn { flex:1; min-width:130px; }
      .pos-topbar-center { display:none; }
      .modal-grid { grid-template-columns:1fr; }
    }
    @media (max-width:600px) {
      .pos-topbar { padding:0 10px; }
      .pos-body { padding:10px; gap:10px; }
      .field-row-3 { grid-template-columns:1fr; }
      .item-fields-grid { grid-template-columns:1fr 1fr; }
      .barcode-row { flex-direction:column; align-items:stretch; }
      .brand-sub { display:none; }
      .search-box { width:140px; }
      .qty-row { grid-template-columns: 100px 1fr 60px 80px 80px 80px 32px; }
    }
  </style>
</asp:Content>
