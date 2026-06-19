<%@ Page Title="Customer Master" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CustomerMaster.aspx.cs" Inherits="LoanManagement.CustomerMaster" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<style>
@import url('https://fonts.googleapis.com/css2?family=Sora:wght@300;400;500;600;700&family=JetBrains+Mono:wght@400;500&display=swap');

:root {
    --primary:       #1a56db;
    --primary-light: #3b82f6;
    --primary-dark:  #1e3a8a;
    --accent:        #06b6d4;
    --success:       #10b981;
    --danger:        #ef4444;
    --warning:       #f59e0b;
    --bg:            #f0f4ff;
    --surface:       #ffffff;
    --surface2:      #f8faff;
    --border:        #dde5f5;
    --text:          #0f172a;
    --text-muted:    #64748b;
    --shadow-sm:     0 1px 4px rgba(26,86,219,0.07);
    --shadow-md:     0 4px 20px rgba(26,86,219,0.12);
    --shadow-lg:     0 12px 40px rgba(26,86,219,0.18);
    --radius:        14px;
    --radius-sm:     8px;
    --transition:    all 0.22s cubic-bezier(.4,0,.2,1);
}

*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

body { font-family: 'Sora', sans-serif; background: var(--bg); color: var(--text); }

/* ── PAGE WRAPPER ── */
.cm-page {
    max-width: 1180px;
    margin: 0 auto;
    padding: 28px 20px 48px;
}

/* ── PAGE TITLE BAR ── */
.cm-topbar {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 28px;
    flex-wrap: wrap;
    gap: 14px;
}
.cm-topbar-left {
    display: flex;
    align-items: center;
    gap: 14px;
}
.cm-topbar-icon {
    width: 48px; height: 48px;
    background: linear-gradient(135deg, var(--primary), var(--accent));
    border-radius: var(--radius-sm);
    display: flex; align-items: center; justify-content: center;
    box-shadow: 0 4px 16px rgba(26,86,219,0.3);
    flex-shrink: 0;
}
.cm-topbar-icon i { font-size: 22px; color: #fff; }
.cm-topbar-title h1 { font-size: 22px; font-weight: 700; letter-spacing: -.4px; line-height: 1.2; }
.cm-topbar-title p  { font-size: 13px; color: var(--text-muted); margin-top: 2px; }

.btn-new {
    background: linear-gradient(135deg, var(--primary), var(--accent));
    color: #fff; border: none;
    padding: 11px 22px;
    border-radius: var(--radius-sm);
    font-family: 'Sora', sans-serif;
    font-size: 13px; font-weight: 600;
    cursor: pointer; letter-spacing: .3px;
    box-shadow: 0 4px 14px rgba(26,86,219,0.28);
    transition: var(--transition);
    display: flex; align-items: center; gap: 7px;
    white-space: nowrap;
}
.btn-new:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(26,86,219,0.38); }
.btn-new:active { transform: translateY(0); }

/* ── ALERT ── */
.cm-alert {
    display: flex; align-items: center; justify-content: space-between;
    gap: 12px;
    padding: 14px 18px;
    border-radius: var(--radius-sm);
    margin-bottom: 22px;
    font-size: 14px; font-weight: 500;
    animation: slideDown .35s ease;
    border-left: 4px solid;
}
.cm-alert.alert-success { background:#ecfdf5; border-color:var(--success); color:#065f46; }
.cm-alert.alert-danger  { background:#fef2f2; border-color:var(--danger);  color:#991b1b; }
.cm-alert .close-btn { background:none; border:none; font-size:20px; cursor:pointer; opacity:.6; line-height:1; }
.cm-alert .close-btn:hover { opacity:1; }

/* ── CARD ── */
.cm-card {
    background: var(--surface);
    border-radius: var(--radius);
    box-shadow: var(--shadow-md);
    margin-bottom: 28px;
    overflow: hidden;
    border: 1px solid var(--border);
    animation: fadeUp .4s ease;
}
.cm-card-header {
    background: linear-gradient(135deg, var(--primary-dark) 0%, var(--primary) 60%, var(--accent) 100%);
    padding: 20px 28px;
    display: flex; align-items: center; gap: 14px;
}
.cm-card-header i { font-size: 20px; color: rgba(255,255,255,.85); flex-shrink: 0; }
.cm-card-header h2 { font-size: 16px; font-weight: 700; color: #fff; letter-spacing: -.2px; }
.cm-card-header p  { font-size: 12px; color: rgba(255,255,255,.7); margin-top: 2px; }
.cm-card-body { padding: 28px; }

/* ── FORM LAYOUT ── */
.form-layout {
    display: grid;
    grid-template-columns: 200px 1fr;
    gap: 32px;
    align-items: start;
}

/* ── PHOTO UPLOAD ── */
.photo-panel {
    display: flex; flex-direction: column; align-items: center; gap: 14px;
}
.photo-wrap {
    position: relative;
    width: 160px; height: 160px;
}
.photo-circle {
    width: 160px; height: 160px;
    border-radius: 50%;
    border: 3px solid var(--primary-light);
    object-fit: cover;
    background: var(--surface2);
    display: block;
    box-shadow: 0 4px 20px rgba(26,86,219,0.15);
    transition: var(--transition);
}
.photo-wrap:hover .photo-circle { border-color: var(--accent); transform: scale(1.03); }
.photo-upload-overlay {
    position: absolute; bottom: 8px; right: 8px;
    width: 36px; height: 36px;
    background: linear-gradient(135deg, var(--primary), var(--accent));
    border-radius: 50%;
    display: flex; align-items: center; justify-content: center;
    cursor: pointer; box-shadow: 0 2px 10px rgba(0,0,0,.25);
    transition: var(--transition);
    border: 2px solid #fff;
}
.photo-upload-overlay:hover { transform: scale(1.12); }
.photo-upload-overlay i { font-size: 14px; color: #fff; }
#fileUpload { display: none; }
.photo-label {
    font-size: 12px; color: var(--text-muted); text-align: center;
    line-height: 1.5; max-width: 160px;
}
.photo-label strong { display: block; color: var(--text); font-size: 13px; font-weight: 600; }

/* ── FIELDS ── */
.fields-panel { display: flex; flex-direction: column; gap: 0; }

.form-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 18px 24px;
}
.form-grid .full-width { grid-column: 1 / -1; }

.form-group { display: flex; flex-direction: column; gap: 6px; }

.form-group label {
    font-size: 12px; font-weight: 600; color: var(--text-muted);
    text-transform: uppercase; letter-spacing: .7px;
    display: flex; align-items: center; gap: 6px;
}
.form-group label i { color: var(--primary-light); font-size: 11px; }
.required-star { color: var(--danger); margin-left: 2px; }

.form-control {
    width: 100%;
    padding: 11px 14px;
    background: var(--surface2);
    border: 1.5px solid var(--border);
    border-radius: var(--radius-sm);
    font-family: 'Sora', sans-serif;
    font-size: 14px;
    color: var(--text);
    transition: var(--transition);
}
.form-control:hover  { border-color: #aac0f0; }
.form-control:focus  { outline: none; border-color: var(--primary-light); background:#fff; box-shadow: 0 0 0 3px rgba(59,130,246,.12); }
textarea.form-control { resize: vertical; min-height: 88px; }

.text-danger { font-size: 11px; color: var(--danger); margin-top: 3px; }

/* ── SECTION DIVIDER ── */
.section-sep {
    margin: 22px 0 18px;
    display: flex; align-items: center; gap: 10px;
}
.section-sep span {
    font-size: 11px; font-weight: 700; color: var(--primary);
    text-transform: uppercase; letter-spacing: 1px; white-space: nowrap;
}
.section-sep::before, .section-sep::after {
    content: ''; flex: 1; height: 1px; background: var(--border);
}
.section-sep::after { flex: 1; }

/* ── BUTTONS ── */
.btn-group {
    display: flex; gap: 12px; flex-wrap: wrap;
    margin-top: 24px; padding-top: 22px;
    border-top: 1px solid var(--border);
    grid-column: 1 / -1;
}

.btn {
    padding: 11px 26px;
    border-radius: var(--radius-sm);
    font-family: 'Sora', sans-serif;
    font-size: 13px; font-weight: 600;
    cursor: pointer; border: none;
    transition: var(--transition);
    display: flex; align-items: center; gap: 7px;
    letter-spacing: .2px;
}
.btn:hover   { transform: translateY(-2px); }
.btn:active  { transform: translateY(0); }

.btn-save   { background: linear-gradient(135deg, var(--primary), var(--accent)); color:#fff; box-shadow: 0 4px 14px rgba(26,86,219,.28); }
.btn-save:hover { box-shadow: 0 6px 20px rgba(26,86,219,.38); }

.btn-update { background: linear-gradient(135deg, var(--warning), #f97316); color:#fff; box-shadow: 0 4px 14px rgba(245,158,11,.28); }
.btn-update:hover { box-shadow: 0 6px 20px rgba(245,158,11,.38); }

.btn-cancel { background: var(--surface2); color: var(--text-muted); border: 1.5px solid var(--border); }
.btn-cancel:hover { background: #fff; color: var(--text); border-color: #aac0f0; }

/* ── STATS BAR ── */
.stats-bar {
    display: grid; grid-template-columns: repeat(3,1fr);
    gap: 16px; margin-bottom: 28px;
}
.stat-card {
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: var(--radius);
    padding: 18px 20px;
    display: flex; align-items: center; gap: 14px;
    box-shadow: var(--shadow-sm);
    transition: var(--transition);
}
.stat-card:hover { box-shadow: var(--shadow-md); transform: translateY(-2px); }
.stat-icon {
    width: 42px; height: 42px;
    border-radius: 10px;
    display: flex; align-items: center; justify-content: center;
    flex-shrink: 0;
}
.stat-icon.blue  { background: #eff6ff; color: var(--primary); }
.stat-icon.green { background: #ecfdf5; color: var(--success); }
.stat-icon.cyan  { background: #ecfeff; color: var(--accent); }
.stat-icon i { font-size: 18px; }
.stat-info .val { font-size: 24px; font-weight: 700; line-height: 1; }
.stat-info .lbl { font-size: 12px; color: var(--text-muted); margin-top: 3px; }

/* ── SEARCH BAR ── */
.search-bar {
    display: flex; align-items: center; gap: 10px;
    background: var(--surface2);
    border: 1.5px solid var(--border);
    border-radius: var(--radius-sm);
    padding: 9px 14px;
    margin-bottom: 20px;
    transition: var(--transition);
}
.search-bar:focus-within { border-color: var(--primary-light); background:#fff; box-shadow: 0 0 0 3px rgba(59,130,246,.1); }
.search-bar i { color: var(--text-muted); font-size: 14px; flex-shrink:0; }
.search-bar input {
    flex: 1; border: none; outline: none; background: transparent;
    font-family: 'Sora', sans-serif; font-size: 14px; color: var(--text);
}

/* ── TABLE ── */
.table-wrap { overflow-x: auto; -webkit-overflow-scrolling: touch; }
table.cm-table {
    width: 100%; border-collapse: collapse;
    font-size: 13.5px;
}
.cm-table thead tr { background: var(--surface2); }
.cm-table th {
    padding: 12px 14px; text-align: left;
    font-size: 11px; font-weight: 700; color: var(--text-muted);
    text-transform: uppercase; letter-spacing: .7px;
    border-bottom: 2px solid var(--border);
    white-space: nowrap;
}
.cm-table td {
    padding: 13px 14px;
    border-bottom: 1px solid #f0f4ff;
    vertical-align: middle;
    color: var(--text);
}
.cm-table tbody tr { transition: var(--transition); }
.cm-table tbody tr:hover { background: #f5f8ff; }
.cm-table tbody tr:last-child td { border-bottom: none; }

/* Customer name cell with avatar */
.cust-name-cell { display: flex; align-items: center; gap: 10px; }
.cust-avatar {
    width: 34px; height: 34px; border-radius: 50%;
    background: linear-gradient(135deg, var(--primary-light), var(--accent));
    display: flex; align-items: center; justify-content: center;
    font-size: 13px; font-weight: 700; color: #fff; flex-shrink: 0;
    text-transform: uppercase;
}
.cust-avatar img { width:34px; height:34px; border-radius:50%; object-fit:cover; }
.cust-name-text { font-weight: 600; font-size: 14px; }

/* Phone badge */
.phone-badge {
    display: inline-flex; align-items: center; gap: 5px;
    background: #eff6ff; color: var(--primary);
    border-radius: 20px; padding: 3px 10px;
    font-size: 12px; font-weight: 500;
    font-family: 'JetBrains Mono', monospace;
}
.wa-badge {
    background: #ecfdf5; color: var(--success);
}
.wa-badge i, .phone-badge i { font-size: 11px; }

/* GST chip */
.gst-chip {
    font-family: 'JetBrains Mono', monospace;
    font-size: 11px; color: var(--text-muted);
    background: var(--surface2);
    border: 1px solid var(--border);
    border-radius: 4px; padding: 2px 6px;
}

/* Action buttons */
.action-btns { display: flex; gap: 6px; align-items: center; }
.btn-action {
    width: 32px; height: 32px;
    border-radius: var(--radius-sm);
    border: none; cursor: pointer;
    display: flex; align-items: center; justify-content: center;
    font-size: 13px; transition: var(--transition);
}
.btn-edit   { background:#eff6ff; color:var(--primary); }
.btn-edit:hover  { background:var(--primary); color:#fff; transform: scale(1.1); }
.btn-delete { background:#fef2f2; color:var(--danger); }
.btn-delete:hover { background:var(--danger); color:#fff; transform: scale(1.1); }

/* Empty state */
.empty-state {
    text-align: center; padding: 60px 20px; color: var(--text-muted);
}
.empty-state i { font-size: 48px; opacity: .25; margin-bottom: 14px; display: block; }
.empty-state p { font-size: 15px; }

/* ── ANIMATIONS ── */
@keyframes fadeUp {
    from { opacity:0; transform:translateY(16px); }
    to   { opacity:1; transform:translateY(0); }
}
@keyframes slideDown {
    from { opacity:0; transform:translateY(-10px); }
    to   { opacity:1; transform:translateY(0); }
}

/* ── RESPONSIVE ── */
@media (max-width: 900px) {
    .form-layout { grid-template-columns: 1fr; }
    .photo-panel { flex-direction: row; align-items: center; gap: 20px; }
    .photo-circle, .photo-wrap { width:100px; height:100px; }
    .photo-label { text-align: left; }
    .stats-bar { grid-template-columns: repeat(3,1fr); gap: 10px; }
}
@media (max-width: 640px) {
    .cm-page { padding: 16px 14px 40px; }
    .cm-topbar { flex-direction: column; align-items: flex-start; }
    .btn-new { width: 100%; justify-content: center; }
    .cm-card-body { padding: 18px; }
    .form-grid { grid-template-columns: 1fr; }
    .form-grid .full-width { grid-column: 1; }
    .stats-bar { grid-template-columns: 1fr; gap: 10px; }
    .stat-card { padding: 14px 16px; }
    .stat-info .val { font-size: 20px; }
    .photo-panel { flex-direction: column; }
    .btn-group { flex-direction: column; }
    .btn { width: 100%; justify-content: center; }
    /* Table: hide less important cols on mobile */
    .col-gst    { display: none; }
    .col-pin    { display: none; }
    .col-wa     { display: none; }
}
@media (max-width: 400px) {
    .cm-table { font-size: 12px; }
    .cm-table th, .cm-table td { padding: 10px 8px; }
    .cust-avatar { display: none; }
}
</style>

<div class="cm-page">

    <!-- Alert Message -->
    <asp:Panel ID="pnlMessage" runat="server" Visible="false">
        <div class="cm-alert <%= pnlMessage.CssClass %>">
            <span><i class="fas fa-info-circle" style="margin-right:8px;"></i><asp:Label ID="lblMessage" runat="server"></asp:Label></span>
            <button class="close-btn" onclick="this.parentElement.style.display='none'">&times;</button>
        </div>
    </asp:Panel>

    <!-- Top Bar -->
    <div class="cm-topbar">
        <div class="cm-topbar-left">
            <div class="cm-topbar-icon"><i class="fas fa-users"></i></div>
            <div class="cm-topbar-title">
                <h1>Customer Master</h1>
                <p>Manage customer profiles &amp; contact details</p>
            </div>
        </div>
        <asp:Button ID="btnNew" runat="server" CssClass="btn-new" 
            OnClick="btnNew_Click" CausesValidation="false"
            Text="+ New Customer" />
    </div>

    <!-- Stats Bar (client-side, populated by JS counting grid rows) -->
    <div class="stats-bar">
        <div class="stat-card">
            <div class="stat-icon blue"><i class="fas fa-users"></i></div>
            <div class="stat-info">
                <div class="val" id="statTotal">—</div>
                <div class="lbl">Total Customers</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon green"><i class="fas fa-user-check"></i></div>
            <div class="stat-info">
                <div class="val" id="statGst">—</div>
                <div class="lbl">With GST No.</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon cyan"><i class="fab fa-whatsapp"></i></div>
            <div class="stat-info">
                <div class="val" id="statWa">—</div>
                <div class="lbl">On WhatsApp</div>
            </div>
        </div>
    </div>

    <!-- Form Card -->
    <div class="cm-card" id="formCard">
        <div class="cm-card-header">
            <i class="fas fa-user-edit"></i>
            <div>
                <h2>Customer Information</h2>
                <p>Fill in all required fields marked with *</p>
            </div>
        </div>
        <div class="cm-card-body">
            <div class="form-layout">

                <!-- Photo Column -->
                <div class="photo-panel">
                    <div class="photo-wrap">
                        <img id="photoPreview" class="photo-circle" src="https://ui-avatars.com/api/?name=Customer&background=1a56db&color=fff&size=160" alt="Customer Photo" />
                        <div class="photo-upload-overlay" onclick="document.getElementById('fileUpload').click();">
                            <i class="fas fa-camera"></i>
                        </div>
                        <input type="file" id="fileUpload" accept="image/*" onchange="previewPhoto(this)" />
                        <asp:HiddenField ID="hfPhotoData" runat="server" />
                    </div>
                    <div class="photo-label">
                        <strong>Customer Photo</strong>
                        Click camera icon to upload.<br/>JPG, PNG up to 2MB.
                    </div>
                </div>

                <!-- Fields Column -->
                <div class="fields-panel">
                    <div class="form-grid">

                        <!-- Basic Info Section -->
                        <div class="full-width">
                            <div class="section-sep"><span><i class="fas fa-id-card" style="margin-right:6px;"></i>Basic Information</span></div>
                        </div>

                        <!-- Customer Name -->
                        <div class="form-group">
                            <label><i class="fas fa-user"></i> Customer Name <span class="required-star">*</span></label>
                            <asp:TextBox ID="txtCustomerName" runat="server" CssClass="form-control"
                                placeholder="Full name"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvCustomerName" runat="server"
                                ControlToValidate="txtCustomerName" ErrorMessage="Customer name is required"
                                CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <!-- Email -->
                        <div class="form-group">
                            <label><i class="fas fa-envelope"></i> Email Address</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
                                placeholder="email@example.com" TextMode="Email"></asp:TextBox>
                        </div>

                        <!-- Phone Number -->
                        <div class="form-group">
                            <label><i class="fas fa-phone"></i> Phone Number <span class="required-star">*</span></label>
                            <asp:TextBox ID="txtPhoneNumber" runat="server" CssClass="form-control"
                                placeholder="10-digit mobile number" TextMode="Phone"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvPhoneNumber" runat="server"
                                ControlToValidate="txtPhoneNumber" ErrorMessage="Phone number is required"
                                CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <!-- WhatsApp Number -->
                        <div class="form-group">
                            <label><i class="fab fa-whatsapp"></i> WhatsApp Number</label>
                            <asp:TextBox ID="txtWhatsAppNumber" runat="server" CssClass="form-control"
                                placeholder="Same as phone if same" TextMode="Phone"></asp:TextBox>
                        </div>

                        <!-- GST / Location Section -->
                        <div class="full-width">
                            <div class="section-sep"><span><i class="fas fa-map-marker-alt" style="margin-right:6px;"></i>Location &amp; Tax</span></div>
                        </div>

                        <!-- Pin Code -->
                        <div class="form-group">
                            <label><i class="fas fa-map-pin"></i> Pin Code</label>
                            <asp:TextBox ID="txtPinCode" runat="server" CssClass="form-control"
                                placeholder="6-digit pin code"></asp:TextBox>
                        </div>

                        <!-- GST Number -->
                        <div class="form-group">
                            <label><i class="fas fa-receipt"></i> GST Number</label>
                            <asp:TextBox ID="txtGSTNumber" runat="server" CssClass="form-control"
                                placeholder="15-character GSTIN"></asp:TextBox>
                        </div>

                        <!-- Address -->
                        <div class="form-group full-width">
                            <label><i class="fas fa-home"></i> Address <span class="required-star">*</span></label>
                            <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control"
                                placeholder="Full delivery / billing address"
                                TextMode="MultiLine" Rows="3"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvAddress" runat="server"
                                ControlToValidate="txtAddress" ErrorMessage="Address is required"
                                CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <!-- Buttons -->
                        <div class="btn-group full-width">
                            <asp:Button ID="btnSave" runat="server" CssClass="btn btn-save"
                                OnClick="btnSave_Click" Text="💾  Save Customer" />
                            <asp:Button ID="btnUpdate" runat="server" CssClass="btn btn-update"
                                OnClick="btnUpdate_Click" Text="✏️  Update Customer" Visible="false" />
                            <asp:Button ID="btnCancel" runat="server" CssClass="btn btn-cancel"
                                OnClick="btnCancel_Click" Text="✕  Cancel" CausesValidation="false" />
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Customer List Card -->
    <div class="cm-card">
        <div class="cm-card-header">
            <i class="fas fa-address-book"></i>
            <div>
                <h2>Customer Directory</h2>
                <p>Search, edit or remove customers</p>
            </div>
        </div>
        <div class="cm-card-body">

            <!-- Search -->
            <div class="search-bar">
                <i class="fas fa-search"></i>
                <input type="text" id="searchInput" placeholder="Search by name, phone, GST…" oninput="filterTable(this.value)" />
            </div>

            <div class="table-wrap">
                <asp:GridView ID="gvCustomers" runat="server" CssClass="cm-table"
                    AutoGenerateColumns="false" OnRowCommand="gvCustomers_RowCommand"
                    DataKeyNames="CustomerId" GridLines="None"
                    EmptyDataText="<div class='empty-state'><i class='fas fa-users'></i><p>No customers found. Add your first customer above!</p></div>">
                    <Columns>
                        <asp:BoundField DataField="CustomerId" HeaderText="#"
                            HeaderStyle-CssClass="col-id" ItemStyle-CssClass="col-id" />
                        <asp:TemplateField HeaderText="Customer Name">
                            <ItemTemplate>
                                <div class="cust-name-cell">
                                    <div class="cust-avatar">
                                        <%# Eval("CustomerName").ToString().Length > 0 ? Eval("CustomerName").ToString().Substring(0,1) : "?" %>
                                    </div>
                                    <span class="cust-name-text"><%# Eval("CustomerName") %></span>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Phone" HeaderStyle-CssClass="col-phone">
                            <ItemTemplate>
                                <span class="phone-badge"><i class="fas fa-phone"></i> <%# Eval("PhoneNumber") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="WhatsApp" HeaderStyle-CssClass="col-wa">
                            <ItemTemplate>
                                <%# !string.IsNullOrEmpty(Eval("WhatsAppNumber")?.ToString())
                                    ? "<span class='phone-badge wa-badge'><i class='fab fa-whatsapp'></i> " + Eval("WhatsAppNumber") + "</span>"
                                    : "<span style='color:#cbd5e1;font-size:12px;'>—</span>" %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="GST No." HeaderStyle-CssClass="col-gst">
                            <ItemTemplate>
                                <%# !string.IsNullOrEmpty(Eval("GSTNumber")?.ToString())
                                    ? "<span class='gst-chip'>" + Eval("GSTNumber") + "</span>"
                                    : "<span style='color:#cbd5e1;font-size:12px;'>—</span>" %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="PinCode" HeaderText="Pin"
                            HeaderStyle-CssClass="col-pin" ItemStyle-CssClass="col-pin" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <div class="action-btns">
                                    <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditCustomer"
                                        CommandArgument='<%# Eval("CustomerId") %>'
                                        CssClass="btn-action btn-edit" CausesValidation="false" Title="Edit">
                                        <i class="fas fa-pen"></i>
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnDelete" Visible="false"  runat="server" CommandName="DeleteCustomer"
                                        CommandArgument='<%# Eval("CustomerId") %>'
                                        CssClass="btn-action btn-delete" CausesValidation="false" Title="Delete"
                                        OnClientClick="return confirm('Delete this customer?');">
                                        <i class="fas fa-trash"></i>
                                    </asp:LinkButton>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>

        </div>
    </div>

</div>

<script>
// Photo preview
function previewPhoto(input) {
    if (input.files && input.files[0]) {
        var reader = new FileReader();
        reader.onload = function(e) {
            document.getElementById('photoPreview').src = e.target.result;
            // Store base64 in hidden field for server use
            var hf = document.getElementById('<%= hfPhotoData.ClientID %>');
            if (hf) hf.value = e.target.result;
        };
        reader.readAsDataURL(input.files[0]);
    }
}

// Live table search
function filterTable(query) {
    var rows = document.querySelectorAll('.cm-table tbody tr');
    query = query.toLowerCase();
    rows.forEach(function(row) {
        row.style.display = row.textContent.toLowerCase().includes(query) ? '' : 'none';
    });
}

// Compute stats from table rows
function computeStats() {
    var rows = document.querySelectorAll('.cm-table tbody tr');
    var total = 0, gstCount = 0, waCount = 0;
    rows.forEach(function(r) {
        if (r.querySelector('.empty-state')) return;
        total++;
        if (r.querySelector('.gst-chip')) gstCount++;
        if (r.querySelector('.wa-badge'))  waCount++;
    });
    document.getElementById('statTotal').textContent = total || '0';
    document.getElementById('statGst').textContent   = gstCount || '0';
    document.getElementById('statWa').textContent    = waCount  || '0';
}

// Alert auto-dismiss
(function() {
    var alerts = document.querySelectorAll('.cm-alert');
    alerts.forEach(function(a) {
        setTimeout(function() {
            a.style.transition = 'opacity .5s';
            a.style.opacity = '0';
            setTimeout(function() { a.style.display='none'; }, 500);
        }, 5000);
    });
})();

window.addEventListener('DOMContentLoaded', computeStats);
</script>
</asp:Content>
