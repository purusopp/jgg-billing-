<%@ Page Title="Item Master" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
  CodeBehind="ItemMaster.aspx.cs" Inherits="TaskManagementSystem.ItemMaster" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
/* ══════════════════════════════════════════
   ROOT & RESET
══════════════════════════════════════════ */
:root {
  --primary:   #ff6b35;
  --primary-d: #e05520;
  --accent:    #1e3a5f;
  --accent-lt: #2d6a9f;
  --success:   #22c55e;
  --warning:   #f59e0b;
  --danger:    #ef4444;
  --info:      #3b82f6;
  --bg:        #f0f2f5;
  --card:      #ffffff;
  --border:    #e5e7eb;
  --text:      #1f2937;
  --muted:     #6b7280;
  --radius:    12px;
  --shadow:    0 2px 12px rgba(0,0,0,0.08);
  --shadow-lg: 0 8px 28px rgba(0,0,0,0.14);
}

/* ══════════════════════════════════════════
   PAGE WRAPPER
══════════════════════════════════════════ */
.im-wrap { padding: 1.5rem; background: var(--bg); min-height: 100vh; }

/* ══════════════════════════════════════════
   PAGE HEADER
══════════════════════════════════════════ */
.im-header {
  background: linear-gradient(135deg, var(--accent) 0%, var(--accent-lt) 100%);
  border-radius: var(--radius);
  padding: 1.4rem 1.8rem;
  color: #fff;
  display: flex; align-items: center; justify-content: space-between;
  flex-wrap: wrap; gap: 1rem;
  margin-bottom: 1.5rem;
  box-shadow: var(--shadow-lg);
  animation: fadeUp .45s ease both;
}
.im-header-left h1 { font-size: 1.65rem; font-weight: 800; margin: 0; letter-spacing: .3px; }
.im-header-left p  { margin: 0; opacity: .78; font-size: .88rem; }
.btn-add-new {
  background: var(--primary); color: #fff;
  border: none; border-radius: 8px;
  padding: .65rem 1.4rem; font-weight: 700; font-size: .9rem;
  display: inline-flex; align-items: center; gap: .45rem;
  cursor: pointer; transition: background .2s, transform .2s, box-shadow .2s;
  box-shadow: 0 4px 14px rgba(255,107,53,.4);
}
.btn-add-new:hover { background: var(--primary-d); transform: translateY(-2px); box-shadow: 0 6px 18px rgba(255,107,53,.45); }

/* ══════════════════════════════════════════
   ALERT
══════════════════════════════════════════ */
.im-alert {
  border-radius: 10px; padding: .9rem 1.2rem;
  margin-bottom: 1rem; font-size: .9rem;
  border-left: 5px solid transparent;
  animation: fadeUp .3s ease both;
}
.alert-success { background:#dcfce7; color:#166534; border-left-color:#22c55e; }
.alert-danger  { background:#fee2e2; color:#991b1b; border-left-color:#ef4444; }
.alert-warning { background:#fef9c3; color:#92400e; border-left-color:#f59e0b; }
.alert-info    { background:#dbeafe; color:#1e40af; border-left-color:#3b82f6; }

/* ══════════════════════════════════════════
   CARD BASE
══════════════════════════════════════════ */
.im-card {
  background: var(--card); border-radius: var(--radius);
  box-shadow: var(--shadow); margin-bottom: 1.5rem; overflow: hidden;
  animation: fadeUp .45s ease both;
}
.im-card-hd {
  padding: .9rem 1.4rem;
  display: flex; align-items: center; justify-content: space-between;
  color: #fff;
}
.im-card-hd h5 { margin: 0; font-weight: 700; font-size: 1rem; display:flex; align-items:center; gap:.5rem; }
.im-card-bd  { padding: 1.4rem; }

.hd-search { background: linear-gradient(135deg, #0ea5e9, #0284c7); }
.hd-form   { background: linear-gradient(135deg, var(--primary), var(--primary-d)); }
.hd-view   { background: linear-gradient(135deg, #7c3aed, #ec4899); }
.hd-list   { background: linear-gradient(135deg, var(--accent), var(--accent-lt)); }

/* ══════════════════════════════════════════
   FORM CONTROLS
══════════════════════════════════════════ */
.fg { margin-bottom: 1.1rem; }
.fg label {
  display: block; font-weight: 700; font-size: .8rem; color: var(--muted);
  text-transform: uppercase; letter-spacing: .5px; margin-bottom: .4rem;
}
.fg label i { margin-right: .35rem; color: var(--primary); }
.fg .req { color: var(--danger); margin-left: 2px; }
.fg .form-control, .fg .form-select {
  border-radius: 8px; border: 1.5px solid var(--border);
  padding: .6rem .9rem; font-size: .9rem; color: var(--text);
  transition: border-color .2s, box-shadow .2s; width: 100%;
}
.fg .form-control:focus, .fg .form-select:focus {
  border-color: var(--primary); box-shadow: 0 0 0 3px rgba(255,107,53,.15); outline: none;
}
.fg .form-control[readonly] { background: #f8fafc; cursor: default; }
.fg small  { color: var(--muted); font-size: .75rem; display: block; margin-top: .25rem; }
.fg .text-danger { font-size: .8rem; color: var(--danger); display: block; margin-top: .2rem; }

/* INPUT GROUP (icon prefix) */
.inp-group { position: relative; }
.inp-group .inp-icon {
  position: absolute; left: .75rem; top: 50%; transform: translateY(-50%);
  color: var(--muted); font-size: .85rem; pointer-events: none;
}
.inp-group .form-control { padding-left: 2.2rem; }

/* ══════════════════════════════════════════
   IMAGE UPLOAD ZONE
══════════════════════════════════════════ */
.upload-zone {
  border: 2px dashed var(--primary); border-radius: 10px;
  padding: 1.5rem; background: #fff8f5; text-align: center;
  transition: background .2s;
  cursor: pointer;
}
.upload-zone:hover { background: #fff0e8; }
.upload-zone i { font-size: 2rem; color: var(--primary); margin-bottom: .5rem; display: block; }
.upload-zone p { margin: 0; font-size: .85rem; color: var(--muted); }
.upload-zone .form-control { margin-top: .75rem; }

/* image preview strip */
#imagePreview {
  display: flex; flex-wrap: wrap; gap: 10px; margin-top: 14px;
}
.prev-thumb {
  position: relative; width: 90px; height: 90px;
  border-radius: 8px; overflow: hidden;
  box-shadow: 0 2px 8px rgba(0,0,0,.12);
  animation: zoomIn .25s ease both;
}
.prev-thumb img { width:100%; height:100%; object-fit:cover; }
.prev-thumb .rm-btn {
  position:absolute; top:3px; right:3px;
  background:rgba(239,68,68,.85); color:#fff;
  border:none; border-radius:50%; width:20px; height:20px;
  font-size:10px; cursor:pointer; display:flex; align-items:center; justify-content:center;
}

/* ══════════════════════════════════════════
   FORM ACTION BUTTONS
══════════════════════════════════════════ */
.form-actions {
  padding-top: 1.2rem; border-top: 1px solid var(--border);
  display: flex; justify-content: center; gap: .75rem; flex-wrap: wrap;
}
.btn-save   { background:var(--accent);   color:#fff; }
.btn-update { background:var(--warning);  color:#fff; }
.btn-cancel { background:#e5e7eb;         color:var(--text); }
.btn-close  { background:#e5e7eb;         color:var(--text); }
.btn-srch   { background:var(--info);     color:#fff; }
.btn-clear  { background:#e5e7eb;         color:var(--text); }
.action-btn {
  padding: .6rem 1.4rem; border-radius: 8px; font-weight: 700;
  font-size: .88rem; border: none; cursor: pointer;
  display: inline-flex; align-items:center; gap:.4rem;
  transition: opacity .2s, transform .2s, box-shadow .2s;
}
.action-btn:hover { opacity:.88; transform:translateY(-1px); box-shadow:0 4px 10px rgba(0,0,0,.15); }

/* ══════════════════════════════════════════
   VIEW DETAILS (read-only fields)
══════════════════════════════════════════ */
.view-field {
  background: #f8fafc; border: 1.5px solid var(--border);
  border-radius: 8px; padding: .55rem .9rem; font-size: .9rem;
  color: var(--text); min-height: 40px;
}
.view-field.multiline { min-height: 70px; white-space: pre-wrap; }

/* ══════════════════════════════════════════
   IMAGE GALLERY (view panel)
══════════════════════════════════════════ */
.img-gallery {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(140px,1fr));
  gap: 14px; padding: 14px;
  background: #f8fafc; border-radius: 10px;
}
.img-card {
  border-radius: 10px; overflow: hidden;
  box-shadow: 0 3px 10px rgba(0,0,0,.1);
  cursor: pointer; transition: transform .2s, box-shadow .2s;
  animation: zoomIn .3s ease both;
}
.img-card:hover { transform: scale(1.04); box-shadow: 0 6px 18px rgba(0,0,0,.16); }
.img-card img { width:100%; height:130px; object-fit:cover; display:block; }
.img-card .img-name {
  background: linear-gradient(0deg,rgba(0,0,0,.7),transparent);
  color:#fff; font-size:.72rem; padding:4px 7px;
  position:absolute; bottom:0; left:0; right:0;
}
.img-card-inner { position:relative; }

/* ══════════════════════════════════════════
   LIGHTBOX MODAL
══════════════════════════════════════════ */
#lightbox {
  display: none; position: fixed; inset: 0;
  background: rgba(0,0,0,.88); z-index: 9999;
  align-items: center; justify-content: center;
  animation: fadeIn .2s ease;
}
#lightbox.open { display: flex; }
#lightbox img {
  max-width: 90vw; max-height: 88vh;
  border-radius: 10px; box-shadow: 0 8px 40px rgba(0,0,0,.5);
  animation: zoomIn .22s ease;
}
#lightbox-close {
  position: absolute; top: 1rem; right: 1.3rem;
  background: rgba(255,255,255,.18); color:#fff;
  border:none; border-radius: 50%; width:40px; height:40px;
  font-size:1.2rem; cursor:pointer; display:flex; align-items:center; justify-content:center;
  transition: background .2s;
}
#lightbox-close:hover { background: rgba(255,255,255,.3); }
#lightbox-caption {
  position:absolute; bottom:1.5rem; left:50%; transform:translateX(-50%);
  color:#fff; background:rgba(0,0,0,.55); padding:.4rem 1rem;
  border-radius:20px; font-size:.85rem;
}

/* ══════════════════════════════════════════
   GRIDVIEW TABLE
══════════════════════════════════════════ */
.im-table { width:100%; border-collapse:collapse; font-size:.875rem; }
.im-table thead th {
  background: var(--accent); color:#fff;
  padding:.85rem 1rem; font-size:.78rem;
  text-transform:uppercase; letter-spacing:.5px;
  font-weight:700; white-space:nowrap;
}
.im-table tbody tr {
  border-bottom:1px solid #f0f2f5;
  transition: background .15s;
  animation: rowIn .35s ease both;
  opacity:0;
}
.im-table tbody tr:nth-child(even)  { background:#fafbfc; }
.im-table tbody tr:hover            { background:#fff4ef !important; }
.im-table td { padding:.75rem 1rem; vertical-align:middle; color:var(--text); }

.im-table tbody tr:nth-child(1)  { animation-delay:.04s }
.im-table tbody tr:nth-child(2)  { animation-delay:.08s }
.im-table tbody tr:nth-child(3)  { animation-delay:.12s }
.im-table tbody tr:nth-child(4)  { animation-delay:.16s }
.im-table tbody tr:nth-child(5)  { animation-delay:.20s }
.im-table tbody tr:nth-child(6)  { animation-delay:.24s }
.im-table tbody tr:nth-child(7)  { animation-delay:.28s }
.im-table tbody tr:nth-child(8)  { animation-delay:.32s }
.im-table tbody tr:nth-child(n+9){ animation-delay:.36s }

/* table thumbnail */
.tbl-img {
  width:48px; height:48px; border-radius:8px; object-fit:cover;
  box-shadow:0 2px 6px rgba(0,0,0,.12); cursor:pointer;
  transition:transform .2s;
}
.tbl-img:hover { transform:scale(1.12); }
.no-img-badge {
  width:48px; height:48px; border-radius:8px;
  background:#f0f2f5; display:inline-flex;
  align-items:center; justify-content:center;
  color:var(--muted); font-size:.7rem; text-align:center;
  border:1px dashed #d1d5db; font-size:.65rem;
}

/* code pill */
.code-pill { background:#e8f0fe; color:#1a56db; border-radius:6px; padding:2px 8px; font-size:.78rem; font-weight:700; font-family:monospace; }

/* stock badge */
.stk-badge { display:inline-flex; align-items:center; gap:4px; border-radius:20px; padding:3px 10px; font-size:.75rem; font-weight:700; }
.stk-in  { background:#dcfce7; color:#166534; border:1px solid #86efac; }
.stk-low { background:#fef9c3; color:#92400e; border:1px solid #fcd34d; }
.stk-out { background:#fee2e2; color:#991b1b; border:1px solid #fca5a5; }

/* price */
.price-lbl { font-weight:800; color:var(--accent); }

/* img-count badge */
.img-count { background:var(--primary); color:#fff; border-radius:20px; padding:2px 9px; font-size:.72rem; font-weight:700; }

/* action buttons */
.tbl-action { display:inline-flex; gap:4px; }
.tbl-btn { width:30px; height:30px; border-radius:7px; border:none; cursor:pointer; font-size:.8rem; display:inline-flex; align-items:center; justify-content:center; transition:opacity .2s, transform .2s; }
.tbl-btn:hover { opacity:.82; transform:translateY(-1px); }
.tbl-btn.view   { background:#dbeafe; color:#1e40af; }
.tbl-btn.edit   { background:#fef9c3; color:#92400e; }
.tbl-btn.delete { background:#fee2e2; color:#991b1b; }

/* pagination */
.pagination { justify-content:center; margin-top:1rem; }
.pagination td a, .pagination td span {
  display:inline-flex; align-items:center; justify-content:center;
  min-width:34px; height:34px; border-radius:7px;
  font-size:.85rem; font-weight:600; text-decoration:none;
  margin:0 2px; transition:all .2s;
}
.pagination td a            { background:#f0f2f5; color:var(--text); }
.pagination td a:hover      { background:var(--primary); color:#fff; }
.pagination td span         { background:var(--primary); color:#fff; }

/* empty state */
.empty-state { padding:3rem; text-align:center; }
.empty-state i { font-size:3rem; color:#d1d5db; display:block; margin-bottom:1rem; }

/* record count badge */
.rec-count { background:rgba(255,255,255,.2); color:#fff; border-radius:20px; padding:2px 12px; font-size:.8rem; font-weight:600; }

/* ══════════════════════════════════════════
   ANIMATIONS
══════════════════════════════════════════ */
@keyframes fadeUp  { from{opacity:0;transform:translateY(16px)} to{opacity:1;transform:translateY(0)} }
@keyframes zoomIn  { from{opacity:0;transform:scale(.88)}       to{opacity:1;transform:scale(1)} }
@keyframes fadeIn  { from{opacity:0} to{opacity:1} }
@keyframes rowIn   { from{opacity:0;transform:translateX(-6px)} to{opacity:1;transform:translateX(0)} }

/* ══════════════════════════════════════════
   RESPONSIVE
══════════════════════════════════════════ */
@media(max-width:768px){
  .im-wrap { padding:.75rem; }
  .im-header-left h1 { font-size:1.25rem; }
  .im-table thead th,.im-table td { padding:.55rem .5rem; font-size:.75rem; }
}
</style>

<!-- ═══════════ LIGHTBOX ═══════════ -->
<div id="lightbox" onclick="closeLightbox(event)">
  <button id="lightbox-close" onclick="document.getElementById('lightbox').classList.remove('open')">
    <i class="fas fa-times"></i>
  </button>
  <img id="lightbox-img" src="" alt="Item Image" />
  <span id="lightbox-caption"></span>
</div>

<div class="im-wrap">

  <!-- ═══ HEADER ═══ -->
  <div class="im-header">
    <div class="im-header-left">
      <h1><i class="fas fa-boxes me-2"></i>Item Master</h1>
      <p>Manage items, prices, stock &amp; images</p>
    </div>
    <asp:Button ID="btnAddNew" runat="server" Text="+ Add New Item"
      CssClass="btn-add-new" OnClick="btnAddNew_Click" CausesValidation="false" />
  </div>

  <!-- ═══ ALERT ═══ -->
  <asp:Panel ID="pnlMessage" runat="server" Visible="false">
    <asp:Label ID="lblMessage" runat="server"></asp:Label>
  </asp:Panel>

  <!-- ═══════════════════════════════════════════════
       SEARCH PANEL
  ════════════════════════════════════════════════ -->
  <asp:Panel ID="pnlSearch" runat="server">
    <div class="im-card" style="animation-delay:.05s">
      <div class="im-card-hd hd-search">
        <h5><i class="fas fa-search"></i> Search Items</h5>
      </div>
      <div class="im-card-bd">
        <div class="row g-3 align-items-end">
          <div class="col-md-5">
            <div class="fg">
              <label><i class="fas fa-cube"></i>Item Name</label>
              <div class="inp-group">
                <i class="fas fa-search inp-icon"></i>
                <asp:TextBox ID="txtSearchItemName" runat="server" CssClass="form-control"
                  placeholder="Search by item name..."></asp:TextBox>
              </div>
            </div>
          </div>
          <asp:DropDownList ID="ddlSearchGroup" Visible="false" runat="server"></asp:DropDownList>
          <div class="col-md-4">
            <div class="fg">
              <label>&nbsp;</label>
              <div style="display:flex;gap:.5rem">
                <asp:Button ID="btnSearch" runat="server" Text="Search" CausesValidation="false"
                  CssClass="action-btn btn-srch" OnClick="btnSearch_Click" />
                <asp:Button ID="btnClearSearch" runat="server" Text="Clear" CausesValidation="false"
                  CssClass="action-btn btn-cancel" OnClick="btnClearSearch_Click" />
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </asp:Panel>

  <!-- ═══════════════════════════════════════════════
       ADD / EDIT FORM PANEL
  ════════════════════════════════════════════════ -->
  <asp:Panel ID="pnlForm" runat="server" Visible="false">
    <div class="im-card" style="animation-delay:.1s">
      <div class="im-card-hd hd-form">
        <h5>
          <i class="fas fa-plus-circle"></i>
          <asp:Label ID="lblFormTitle" runat="server" Text="Add New Item"></asp:Label>
        </h5>
      </div>
      <div class="im-card-bd">

        <!-- Row 1: ID / Code / Model -->
        <div class="row g-3">
          <div class="col-md-4">
            <div class="fg">
              <label><i class="fas fa-id-badge"></i>Item ID</label>
              <asp:TextBox ID="txtItemId" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
              <small>Auto-generated</small>
            </div>
          </div>
          <div class="col-md-4">
            <div class="fg">
              <label><i class="fas fa-barcode"></i>Item Code <span class="req">*</span></label>
              <asp:TextBox ID="txtItemCode" runat="server" CssClass="form-control" placeholder="e.g. ITM-001"></asp:TextBox>
              <asp:RequiredFieldValidator ID="rfvItemCode" runat="server" ControlToValidate="txtItemCode"
                ErrorMessage="Item code is required" CssClass="text-danger" ValidationGroup="ItemForm" Display="Dynamic" />
            </div>
          </div>
          <div class="col-md-4">
            <div class="fg">
              <label><i class="fas fa-cube"></i>Model Number</label>
              <asp:TextBox ID="txtItemModelNumber" runat="server" CssClass="form-control"
                placeholder="Optional model number" MaxLength="150"></asp:TextBox>
            </div>
          </div>
        </div>

        <!-- Row 2: Name / Tamil Name (hidden) -->
        <div class="row g-3">
          <div class="col-md-6">
            <div class="fg">
              <label><i class="fas fa-boxes"></i>Item Name <span class="req">*</span></label>
              <asp:TextBox ID="txtItemName" runat="server" CssClass="form-control"
                placeholder="Enter item name" MaxLength="100"></asp:TextBox>
              <asp:RequiredFieldValidator ID="rfvItemName" runat="server" ControlToValidate="txtItemName"
                ErrorMessage="Item name is required" CssClass="text-danger" ValidationGroup="ItemForm" Display="Dynamic" />
            </div>
          </div>
          <div class="col-md-6">
            <asp:TextBox ID="txtItemTamilName" Visible="false" runat="server" CssClass="form-control"
              placeholder="Enter item name in Tamil" MaxLength="100"></asp:TextBox>
          </div>
        </div>

        <!-- Row 3: Category / Item Type -->
        <div class="row g-3">
          <div class="col-md-6">
            <div class="fg">
              <label><i class="fas fa-folder"></i>Category <span class="req">*</span></label>
              <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control">
                <asp:ListItem Value="">-- Select Category --</asp:ListItem>
              </asp:DropDownList>
              <asp:RequiredFieldValidator ID="rfvCategory" runat="server" ControlToValidate="ddlCategory"
                ErrorMessage="Category is required" CssClass="text-danger" ValidationGroup="ItemForm" Display="Dynamic" />
            </div>
          </div>
          <div class="col-md-6">
            <div class="fg">
              <label><i class="fas fa-cube"></i>Item Type <span class="req">*</span></label>
              <asp:DropDownList ID="ddlItemType" runat="server" CssClass="form-control">
                <asp:ListItem Value="">-- Select Item Type --</asp:ListItem>
                <asp:ListItem Value="Standard">Standard</asp:ListItem>
                <asp:ListItem Value="Small">Small</asp:ListItem>
                <asp:ListItem Value="Big">Big</asp:ListItem>
                <asp:ListItem Value="Large">Large</asp:ListItem>
              </asp:DropDownList>
              <asp:RequiredFieldValidator ID="rfvItemType" runat="server" ControlToValidate="ddlItemType"
                ErrorMessage="Item type is required" CssClass="text-danger" ValidationGroup="ItemForm" Display="Dynamic" />
            </div>
          </div>
        </div>

        <!-- Row 4: Supplier / Price -->
        <div class="row g-3">
          <div class="col-md-6">
            <div class="fg">
              <label><i class="fas fa-industry"></i>Supplier <span class="req">*</span></label>
              <asp:DropDownList ID="ddlSupplier" runat="server" CssClass="form-control">
                <asp:ListItem Value="">-- Select Supplier --</asp:ListItem>
              </asp:DropDownList>
              <asp:RequiredFieldValidator ID="rfvSupplier" runat="server" ControlToValidate="ddlSupplier"
                ErrorMessage="Supplier is required" CssClass="text-danger" ValidationGroup="ItemForm" Display="Dynamic" />
            </div>
          </div>
          <div class="col-md-6">
            <div class="fg">
              <label><i class="fas fa-rupee-sign"></i>Price <span class="req">*</span></label>
              <div class="inp-group">
                <i class="fas fa-rupee-sign inp-icon" style="font-size:.75rem"></i>
                <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control"
                  placeholder="0.00" TextMode="Number"></asp:TextBox>
              </div>
              <asp:RequiredFieldValidator ID="rfvPrice" runat="server" ControlToValidate="txtPrice"
                ErrorMessage="Price is required" CssClass="text-danger" ValidationGroup="ItemForm" Display="Dynamic" />
            </div>
          </div>
        </div>

        <!-- Row 5: UOM / GST / Offer Price -->
        <div class="row g-3">
          <div class="col-md-4">
            <div class="fg">
              <label><i class="fas fa-weight"></i>Unit of Measurement <span class="req">*</span></label>
              <asp:DropDownList ID="ddlUOM" runat="server" CssClass="form-control">
                <asp:ListItem Value="">-- Select UOM --</asp:ListItem>
              </asp:DropDownList>
              <asp:RequiredFieldValidator ID="rfvUOM" runat="server" ControlToValidate="ddlUOM"
                ErrorMessage="UOM is required" CssClass="text-danger" ValidationGroup="ItemForm" Display="Dynamic" />
            </div>
          </div>
          <div class="col-md-4">
            <div class="fg">
              <label><i class="fas fa-percent"></i>GST Rate <span class="req">*</span></label>
              <asp:DropDownList ID="ddlGSTRate" runat="server" CssClass="form-control">
                <asp:ListItem Value="">-- Select GST --</asp:ListItem>
              </asp:DropDownList>
              <asp:RequiredFieldValidator ID="rfvGSTRate" runat="server" ControlToValidate="ddlGSTRate"
                ErrorMessage="GST rate is required" CssClass="text-danger" ValidationGroup="ItemForm" Display="Dynamic" />
            </div>
          </div>
          <div class="col-md-4">
            <div class="fg">
              <label><i class="fas fa-tag"></i>Offer Price <small style="text-transform:none;font-weight:400">(optional)</small></label>
              <div class="inp-group">
                <i class="fas fa-rupee-sign inp-icon" style="font-size:.75rem"></i>
                <asp:TextBox ID="txtOfferPrice" runat="server" CssClass="form-control"
                  placeholder="Leave blank if none" TextMode="Number"></asp:TextBox>
              </div>
            </div>
          </div>
        </div>

        <!-- Row 6: Bar Code / HSN -->
        <div class="row g-3">
          <div class="col-md-6">
            <div class="fg">
              <label><i class="fas fa-barcode"></i>Bar Code Number</label>
              <asp:TextBox ID="txtBarCode" runat="server" CssClass="form-control"
                placeholder="Enter bar code" MaxLength="50"></asp:TextBox>
            </div>
          </div>
          <div class="col-md-6">
            <div class="fg">
              <label><i class="fas fa-cube"></i>HSN Code <span class="req">*</span></label>
              <asp:TextBox ID="txtHSNCode" runat="server" CssClass="form-control"
                placeholder="e.g. 8471" MaxLength="20"></asp:TextBox>
              <asp:RequiredFieldValidator ID="rfvHSNCode" runat="server" ControlToValidate="txtHSNCode"
                ErrorMessage="HSN code is required" CssClass="text-danger" ValidationGroup="ItemForm" Display="Dynamic" />
            </div>
          </div>
        </div>

        <!-- Row 7: Images -->
        <div class="fg">
          <label><i class="fas fa-images"></i>Item Images</label>
          <div class="upload-zone">
            <i class="fas fa-cloud-upload-alt"></i>
            <p>Click to select images or drag &amp; drop<br><small>JPEG, PNG, GIF · Max 5 MB each</small></p>
            <asp:FileUpload ID="fuItemImages" runat="server" CssClass="form-control"
              AllowMultiple="true" accept="image/*" onchange="previewImages(this)" />
          </div>
          <div id="imagePreview"></div>
        </div>

        <!-- Row 8: Description -->
        <div class="fg">
          <label><i class="fas fa-align-left"></i>Description</label>
          <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" CssClass="form-control"
            placeholder="Enter item description (optional)" MaxLength="500" Rows="3"></asp:TextBox>
        </div>

        <!-- Action Buttons -->
        <div class="form-actions">
          <asp:Button ID="btnSave" runat="server" Text="💾 Save Item" CssClass="action-btn btn-save"
            OnClick="btnSave_Click" ValidationGroup="ItemForm" />
          <asp:Button ID="btnUpdate" runat="server" Text="✏️ Update Item" CssClass="action-btn btn-update"
            OnClick="btnUpdate_Click" ValidationGroup="ItemForm" Visible="false" />
          <asp:Button ID="btnCancel" runat="server" Text="✖ Cancel" CssClass="action-btn btn-cancel"
            OnClick="btnCancel_Click" CausesValidation="false" />
        </div>

        <asp:HiddenField ID="hfItemId" runat="server" />
      </div>
    </div>
  </asp:Panel>

  <!-- ═══════════════════════════════════════════════
       VIEW DETAILS PANEL
  ════════════════════════════════════════════════ -->
  <asp:Panel ID="pnlViewDetails" runat="server" Visible="false">
    <div class="im-card" style="animation-delay:.1s">
      <div class="im-card-hd hd-view">
        <h5><i class="fas fa-eye"></i> Item Details</h5>
      </div>
      <div class="im-card-bd">

        <div class="row g-3">
          <div class="col-md-3">
            <div class="fg"><label><i class="fas fa-id-badge"></i>Item ID</label>
              <div class="view-field"><asp:Label ID="lblViewId" runat="server"></asp:Label></div></div>
          </div>
          <div class="col-md-5">
            <div class="fg"><label><i class="fas fa-boxes"></i>Item Name</label>
              <div class="view-field"><asp:Label ID="lblViewItemName" runat="server"></asp:Label></div></div>
          </div>
          <div class="col-md-4">
            <div class="fg"><label><i class="fas fa-folder"></i>Category</label>
              <div class="view-field"><asp:Label ID="lblViewCategory" runat="server"></asp:Label></div></div>
          </div>
        </div>

        <div class="row g-3">
          <div class="col-md-3">
            <div class="fg"><label><i class="fas fa-rupee-sign"></i>Price</label>
              <div class="view-field"><asp:Label ID="lblViewPrice" runat="server"></asp:Label></div></div>
          </div>
          <div class="col-md-3">
            <div class="fg"><label><i class="fas fa-percent"></i>GST Rate</label>
              <div class="view-field"><asp:Label ID="lblViewGST" runat="server"></asp:Label></div></div>
          </div>
          <div class="col-md-3">
            <div class="fg"><label><i class="fas fa-tag"></i>Offer Price</label>
              <div class="view-field"><asp:Label ID="lblViewOfferPrice" runat="server"></asp:Label></div></div>
          </div>
          <div class="col-md-3">
            <div class="fg"><label><i class="fas fa-weight"></i>UOM</label>
              <div class="view-field"><asp:Label ID="lblViewUOMNew" runat="server"></asp:Label></div></div>
          </div>
        </div>

        <div class="row g-3">
          <div class="col-md-6">
            <div class="fg"><label><i class="fas fa-language"></i>Tamil Name</label>
              <div class="view-field"><asp:Label ID="lblViewTamilName" runat="server" Text="—"></asp:Label></div></div>
          </div>
          <div class="col-md-6">
            <div class="fg"><label><i class="fas fa-layer-group"></i>Group</label>
              <div class="view-field"><asp:Label ID="lblViewGroup" runat="server" Text="—"></asp:Label></div></div>
          </div>
        </div>

        <div class="fg"><label><i class="fas fa-align-left"></i>Description</label>
          <div class="view-field multiline"><asp:Label ID="lblViewDescription" runat="server" Text="—"></asp:Label></div>
        </div>

        <div class="fg"><label><i class="fas fa-calendar-alt"></i>Created Date</label>
          <div class="view-field"><asp:Label ID="lblViewCreatedDate" runat="server"></asp:Label></div>
        </div>

        <!-- Images Gallery -->
        <div class="fg">
          <label><i class="fas fa-images"></i>Item Images</label>
          <div class="img-gallery">
            <asp:Repeater ID="rptrImages" runat="server">
              <ItemTemplate>
                <div class="img-card" onclick="openLightbox('<%# Eval("ImagePath") %>','<%# Eval("ImageName") %>')">
                  <div class="img-card-inner">
                    <img src='<%# Eval("ImagePath") %>' alt='<%# Eval("ImageName") %>'
                      onerror="this.src='https://via.placeholder.com/140x130?text=No+Image'" />
                    <div class="img-name"><%# Eval("ImageName") %></div>
                  </div>
                </div>
              </ItemTemplate>
            </asp:Repeater>
          </div>
          <asp:Label ID="lblNoImages" runat="server" Visible="false"
            Text="No images uploaded for this item." CssClass="text-muted d-block mt-2" style="font-size:.85rem"></asp:Label>
        </div>

        <div class="form-actions">
          <asp:Button ID="btnCloseView" runat="server" Text="✖ Close" CssClass="action-btn btn-close"
            OnClick="btnCloseView_Click" CausesValidation="false" />
        </div>
      </div>
    </div>
  </asp:Panel>

  <!-- ═══════════════════════════════════════════════
       ITEM LIST GRID
  ════════════════════════════════════════════════ -->
  <div class="im-card" style="animation-delay:.15s">
    <div class="im-card-hd hd-list">
      <h5><i class="fas fa-list"></i> Item List</h5>
      <asp:Label ID="lblRecordCount" runat="server" CssClass="rec-count" Text="0 Records"></asp:Label>
    </div>
    <div class="im-card-bd" style="padding:0">
      <div class="table-responsive">
        <asp:GridView ID="gvItems" runat="server" CssClass="data-table"
          AutoGenerateColumns="false" OnRowCommand="gvItems_RowCommand" DataKeyNames="Id"
          AllowPaging="true" PageSize="10" OnPageIndexChanging="gvItems_PageIndexChanging">
          <PagerStyle CssClass="pagination" />
          <Columns>

           
            <asp:TemplateField HeaderText="#" ItemStyle-Width="40px" ItemStyle-HorizontalAlign="Center">
              <ItemTemplate><%# Container.DataItemIndex + 1 %></ItemTemplate>
            </asp:TemplateField>

          
            <asp:TemplateField HeaderText="Image" ItemStyle-Width="64px" ItemStyle-HorizontalAlign="Center">
              <ItemTemplate>
                <%# Convert.ToInt32(Eval("ImageCount")) > 0
                    ? "<img class='tbl-img' src='ItemImages/thumb_" + Eval("Id") + ".jpg' onerror=\"this.onerror=null;this.src='ItemImages/placeholder.png'\" onclick=\"openLightboxById('" + Eval("Id") + "')\" />"
                    : "<span class='no-img-badge'><i class='fas fa-image'></i></span>" %>
              </ItemTemplate>
            </asp:TemplateField>

           
            <asp:TemplateField HeaderText="Code" ItemStyle-Width="100px">
              <ItemTemplate><span class="code-pill"><%# Eval("ItemCode") ?? "—" %></span></ItemTemplate>
            </asp:TemplateField>

            
            <asp:BoundField DataField="ItemName" HeaderText="Item Name" ItemStyle-Width="160px" NullDisplayText="—" />

           
            <asp:BoundField DataField="CategoryName" HeaderText="Category" ItemStyle-Width="110px" NullDisplayText="—" />

           
            <asp:BoundField DataField="SupplierName" HeaderText="Supplier" ItemStyle-Width="110px" NullDisplayText="N/A" />

           
            <asp:TemplateField HeaderText="Price" ItemStyle-Width="90px" ItemStyle-HorizontalAlign="Right">
              <ItemTemplate>
                <span class="price-lbl">₹<%# String.Format("{0:N2}", Eval("Price") ?? 0) %></span>
              </ItemTemplate>
            </asp:TemplateField>

            
            <asp:BoundField DataField="BarCodeNumber" HeaderText="Bar Code" ItemStyle-Width="100px" NullDisplayText="—" />

         
            <asp:BoundField DataField="HSNCode" HeaderText="HSN" ItemStyle-Width="80px"
              ItemStyle-HorizontalAlign="Center" NullDisplayText="—" />

            
            <asp:TemplateField HeaderText="Images" ItemStyle-Width="80px" ItemStyle-HorizontalAlign="Center">
              <ItemTemplate>
                <span class="img-count"><i class="fas fa-image me-1"></i><%# Eval("ImageCount") ?? 0 %></span>
              </ItemTemplate>
            </asp:TemplateField>

           
            <asp:TemplateField HeaderText="Actions" ItemStyle-Width="110px" ItemStyle-HorizontalAlign="Center">
              <ItemTemplate>
                <div class="tbl-action">
                  <asp:LinkButton ID="btnView" runat="server" CommandName="ViewItem"
                    CommandArgument='<%# Eval("Id") %>' CssClass="tbl-btn view" ToolTip="View">
                    <i class="fas fa-eye"></i>
                  </asp:LinkButton>
                  <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditItem"
                    CommandArgument='<%# Eval("Id") %>' CssClass="tbl-btn edit" ToolTip="Edit">
                    <i class="fas fa-edit"></i>
                  </asp:LinkButton>
                  <asp:LinkButton ID="btnDelete" Visible="false" runat="server" CommandName="DeleteItem"
                    CommandArgument='<%# Eval("Id") %>' CssClass="tbl-btn delete" ToolTip="Delete"
                    OnClientClick="return confirm('Delete this item?');">
                    <i class="fas fa-trash"></i>
                  </asp:LinkButton>
                </div>
              </ItemTemplate>
            </asp:TemplateField>

          </Columns>
          <EmptyDataTemplate>
            <div class="empty-state">
              <i class="fas fa-box-open"></i>
              <h6 style="color:#6b7280">No items found</h6>
              <p style="color:#9ca3af;font-size:.85rem">Click "Add New Item" to create your first item.</p>
            </div>
          </EmptyDataTemplate>
        </asp:GridView>
      </div>
    </div>
  </div>

</div><!-- /.im-wrap -->

<script>
    /* ── Image preview strip ── */
    function previewImages(input) {
        var container = document.getElementById('imagePreview');
        container.innerHTML = '';
        if (!input.files) return;
        Array.from(input.files).forEach(function (file, idx) {
            if (!file.type.startsWith('image/')) return;
            var reader = new FileReader();
            reader.onload = function (e) {
                var d = document.createElement('div');
                d.className = 'prev-thumb';
                d.innerHTML = '<img src="' + e.target.result + '" alt="preview" />'
                    + '<button class="rm-btn" type="button" onclick="this.parentNode.remove()" title="Remove"><i class="fas fa-times"></i></button>';
                container.appendChild(d);
            };
            reader.readAsDataURL(file);
        });
    }

    /* ── Lightbox ── */
    function openLightbox(src, caption) {
        document.getElementById('lightbox-img').src = src;
        document.getElementById('lightbox-caption').textContent = caption || '';
        document.getElementById('lightbox').classList.add('open');
    }
    function closeLightbox(e) {
        if (e.target === document.getElementById('lightbox'))
            document.getElementById('lightbox').classList.remove('open');
    }
    document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape') document.getElementById('lightbox').classList.remove('open');
    });
</script>

</asp:Content>
