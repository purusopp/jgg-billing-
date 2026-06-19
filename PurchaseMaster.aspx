<%@ Page Title="Purchase Master" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PurchaseMaster.aspx.cs" Inherits="LoanManagement.PurchaseMaster" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />

<style>
/* ═══════════════════════════════════════
   CSS VARIABLES
═══════════════════════════════════════ */
:root {
    --primary:#3b82f6; --primary-dark:#1d4ed8; --primary-light:#eff6ff;
    --success:#10b981; --success-dark:#047857; --success-light:#ecfdf5;
    --danger:#ef4444;  --danger-dark:#b91c1c;  --danger-light:#fef2f2;
    --warning:#f59e0b; --warning-light:#fffbeb;
    --info:#06b6d4;    --info-light:#ecfeff;
    --purple:#8b5cf6;  --purple-light:#f5f3ff;
    --border:#e5e7eb;
    --text-primary:#111827; --text-secondary:#6b7280;
    --bg-light:#f9fafb; --white:#ffffff;
    --shadow-sm:0 1px 3px rgba(0,0,0,.08);
    --shadow-md:0 4px 12px rgba(0,0,0,.10);
    --shadow-lg:0 10px 40px rgba(0,0,0,.15);
    --radius-sm:6px; --radius-md:10px; --radius-lg:16px;
    --transition:all .25s cubic-bezier(.4,0,.2,1);
}

/* ═══════════════════════════════════════
   ANIMATIONS
═══════════════════════════════════════ */
@keyframes fadeIn      { from{opacity:0}                          to{opacity:1} }
@keyframes fadeInUp    { from{opacity:0;transform:translateY(20px)} to{opacity:1;transform:translateY(0)} }
@keyframes slideInDown { from{opacity:0;transform:translateY(-32px)} to{opacity:1;transform:translateY(0)} }
@keyframes slideInRight{ from{opacity:0;transform:translateX(20px)}  to{opacity:1;transform:translateX(0)} }
@keyframes slideInLeft { from{opacity:0;transform:translateX(-20px)} to{opacity:1;transform:translateX(0)} }
@keyframes zoomIn      { from{opacity:0;transform:scale(.88)}    to{opacity:1;transform:scale(1)} }
@keyframes pulse       { 0%,100%{transform:scale(1)} 50%{transform:scale(1.07)} }
@keyframes spin        { to{transform:rotate(360deg)} }
@keyframes successPop  { 0%{transform:scale(.8);opacity:0} 60%{transform:scale(1.12)} 100%{transform:scale(1);opacity:1} }
@keyframes rowSlideIn  { from{opacity:0;transform:translateX(-10px)} to{opacity:1;transform:translateX(0)} }
@keyframes badgePop    { 0%{transform:scale(0)} 70%{transform:scale(1.18)} 100%{transform:scale(1)} }
@keyframes glowPulse   { 0%,100%{box-shadow:0 0 0 0 rgba(59,130,246,.35)} 50%{box-shadow:0 0 0 7px rgba(59,130,246,0)} }
@keyframes shimmer     { 0%{background-position:-400px 0} 100%{background-position:400px 0} }
@keyframes autoFill    { 0%{background:#dbeafe;border-color:#3b82f6} 60%{background:#d1fae5;border-color:#10b981} 100%{background:var(--white);border-color:var(--border)} }
@keyframes headerFloat { 0%,100%{transform:translateY(0)} 50%{transform:translateY(-3px)} }
@keyframes statCount   { from{transform:scale(.7);opacity:0} to{transform:scale(1);opacity:1} }
@keyframes borderRun   {
    0%  {background-position:0 0,100% 0,100% 100%,0 100%}
    100%{background-position:100% 0,100% 100%,0 100%,0 0}
}

*{box-sizing:border-box;}

/* ═══════════════════════════════════════
   PAGE HEADER
═══════════════════════════════════════ */
.page-header {
    display:flex; justify-content:space-between; align-items:center;
    margin-bottom:14px; padding:16px 22px;
    background:linear-gradient(135deg,#1d4ed8 0%,#6d28d9 55%,#db2777 100%);
    border-radius:var(--radius-lg); color:white;
    box-shadow:0 6px 24px rgba(29,78,216,.4);
    animation:slideInDown .45s cubic-bezier(.34,1.56,.64,1);
    position:relative; overflow:hidden;
}
.page-header::before{content:'';position:absolute;top:-55%;right:-8%;width:270px;height:270px;background:rgba(255,255,255,.06);border-radius:50%;}
.page-header::after {content:'';position:absolute;bottom:-65%;left:4%;width:190px;height:190px;background:rgba(255,255,255,.04);border-radius:50%;}
.page-header-left{display:flex;align-items:center;gap:12px;z-index:1;}
.page-header-icon{
    width:44px;height:44px;background:rgba(255,255,255,.18);
    border-radius:var(--radius-md);display:flex;align-items:center;justify-content:center;
    font-size:1.25rem;animation:pulse 2.5s infinite;backdrop-filter:blur(4px);
}
.page-header h2{margin:0;font-size:1.3rem;font-weight:700;letter-spacing:-.02em;}
.page-header p {margin:2px 0 0;opacity:.82;font-size:.8rem;}
.header-actions{display:flex;gap:8px;z-index:1;}

/* ═══════════════════════════════════════
   STATS BAR
═══════════════════════════════════════ */
.stats-bar{
    display:grid;grid-template-columns:repeat(4,1fr);gap:10px;
    margin-bottom:14px;animation:fadeInUp .5s ease .1s both;
}
.stat-card{
    background:var(--white);border:1px solid var(--border);
    border-radius:var(--radius-md);padding:11px 14px;
    display:flex;align-items:center;gap:12px;
    box-shadow:var(--shadow-sm);transition:var(--transition);
    animation:statCount .4s ease both;
}
.stat-card:nth-child(1){animation-delay:.05s}
.stat-card:nth-child(2){animation-delay:.10s}
.stat-card:nth-child(3){animation-delay:.15s}
.stat-card:nth-child(4){animation-delay:.20s}
.stat-card:hover{transform:translateY(-3px);box-shadow:var(--shadow-md);}
.stat-icon{width:40px;height:40px;border-radius:var(--radius-md);display:flex;align-items:center;justify-content:center;font-size:1.05rem;flex-shrink:0;}
.stat-icon.blue  {background:var(--primary-light);color:var(--primary);}
.stat-icon.green {background:var(--success-light);color:var(--success);}
.stat-icon.amber {background:var(--warning-light);color:var(--warning);}
.stat-icon.purple{background:var(--purple-light);color:var(--purple);}
.stat-label{font-size:.72rem;color:var(--text-secondary);font-weight:500;}
.stat-value{font-size:1.2rem;font-weight:700;color:var(--text-primary);line-height:1.2;}

/* ═══════════════════════════════════════
   BUTTONS
═══════════════════════════════════════ */
.btn{
    display:inline-flex;align-items:center;gap:6px;
    padding:8px 15px;border-radius:var(--radius-sm);border:none;
    cursor:pointer;font-weight:600;font-size:.855rem;
    transition:var(--transition);text-decoration:none;
    white-space:nowrap;position:relative;overflow:hidden;
}
.btn::after{content:'';position:absolute;inset:0;background:rgba(255,255,255,0);transition:background .2s;}
.btn:hover::after{background:rgba(255,255,255,.13);}
.btn:active{transform:scale(.96);}
.btn-primary{background:var(--primary);color:white;box-shadow:0 2px 8px rgba(59,130,246,.38);}
.btn-primary:hover{background:var(--primary-dark);box-shadow:0 4px 16px rgba(59,130,246,.52);transform:translateY(-1px);}
.btn-success{background:var(--success);color:white;box-shadow:0 2px 8px rgba(16,185,129,.38);}
.btn-success:hover{background:var(--success-dark);transform:translateY(-1px);}
.btn-danger {background:var(--danger);color:white;box-shadow:0 2px 6px rgba(239,68,68,.32);}
.btn-danger:hover{background:var(--danger-dark);transform:translateY(-1px);}
.btn-warning{background:var(--warning);color:white;}
.btn-warning:hover{background:#d97706;transform:translateY(-1px);}
.btn-info   {background:var(--info);color:white;}
.btn-info:hover{background:#0891b2;transform:translateY(-1px);}
.btn-light  {background:#f3f4f6;color:var(--text-primary);border:1px solid var(--border);}
.btn-light:hover{background:#e5e7eb;}
.btn-purple {background:var(--purple);color:white;box-shadow:0 2px 8px rgba(139,92,246,.38);}
.btn-purple:hover{background:#7c3aed;transform:translateY(-1px);}
.btn-sm{padding:5px 10px;font-size:.77rem;}
.btn-xs{padding:4px 8px;font-size:.71rem;}
.btn-lg{padding:10px 20px;font-size:.93rem;}

/* ═══════════════════════════════════════
   FORM PANEL  (no-scroll)
═══════════════════════════════════════ */
.form-panel{
    background:var(--white);border:1px solid var(--border);
    border-radius:var(--radius-lg);box-shadow:var(--shadow-md);
    margin-bottom:14px;animation:zoomIn .38s ease;overflow:hidden;
}
.form-header{
    padding:12px 18px;border-bottom:1px solid var(--border);
    display:flex;justify-content:space-between;align-items:center;
    background:linear-gradient(135deg,#f8fafc 0%,#f1f5f9 100%);
}
.form-header-left{display:flex;align-items:center;gap:10px;}
.form-header-icon{width:30px;height:30px;border-radius:var(--radius-sm);background:var(--primary-light);color:var(--primary);display:flex;align-items:center;justify-content:center;font-size:.88rem;}
.form-header h3{margin:0;font-size:.95rem;font-weight:700;color:var(--text-primary);}
.form-body{padding:14px 18px;}

/* Section dividers */
.sec-div{display:flex;align-items:center;gap:8px;margin:12px 0 8px;}
.sec-div-icon{width:24px;height:24px;background:var(--primary-light);border-radius:var(--radius-sm);display:flex;align-items:center;justify-content:center;color:var(--primary);font-size:.72rem;flex-shrink:0;}
.sec-div-text{font-size:.8rem;font-weight:700;color:var(--text-primary);white-space:nowrap;}
.sec-div-line{flex:1;height:1px;background:var(--border);}

/* ═══════════════════════════════════════
   FORM GRIDS
═══════════════════════════════════════ */
.form-grid  {display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:10px;margin-bottom:10px;}
.fg-6{grid-template-columns:repeat(6,1fr);}
.fg-5{grid-template-columns:repeat(5,1fr);}
.fg-4{grid-template-columns:repeat(4,1fr);}
.fg-3{grid-template-columns:repeat(3,1fr);}
.fg-2{grid-template-columns:repeat(2,1fr);}

.form-group{display:flex;flex-direction:column;gap:3px;}
.form-group label{font-size:.74rem;font-weight:600;color:var(--text-secondary);display:flex;align-items:center;gap:4px;}
.form-group label i{font-size:.66rem;}

.form-control,.form-select{
    padding:7px 10px;border:1.5px solid var(--border);
    border-radius:var(--radius-sm);font-size:.84rem;
    transition:var(--transition);background:var(--white);
    color:var(--text-primary);width:100%;
}
.form-control:focus,.form-select:focus{
    outline:none;border-color:var(--primary);
    box-shadow:0 0 0 3px rgba(59,130,246,.12);transform:translateY(-1px);
}
.form-control.readonly-field{background:#f8fafc;color:var(--text-secondary);cursor:not-allowed;}
.form-control.auto-filled,.form-select.auto-filled{animation:autoFill .9s ease forwards;}

.input-group{position:relative;display:flex;}
.input-group .input-icon{position:absolute;left:9px;top:50%;transform:translateY(-50%);color:var(--text-secondary);font-size:.72rem;pointer-events:none;}
.input-group .form-control{padding-left:27px;}

.required{color:var(--danger);margin-left:2px;}
.validator-msg{font-size:.7rem;color:var(--danger);display:flex;align-items:center;gap:3px;animation:fadeIn .2s;}

/* Auto-fill badge */
.auto-tag{
    display:inline-flex;align-items:center;gap:3px;
    font-size:.58rem;font-weight:700;padding:1px 5px;
    background:var(--success-light);color:var(--success-dark);
    border-radius:3px;margin-left:4px;animation:badgePop .3s ease;
}

/* ═══════════════════════════════════════
   AUTO-FILL PANEL  (item master card)
═══════════════════════════════════════ */
.autofill-card{
    display:none;
    background:linear-gradient(135deg,#f0fdf4,#ecfdf5);
    border:1.5px solid #6ee7b7;border-radius:var(--radius-md);
    padding:10px 14px;margin-bottom:8px;
    animation:slideInLeft .3s ease;
}
.autofill-card.show{display:flex;align-items:center;gap:12px;flex-wrap:wrap;}
.autofill-icon{width:36px;height:36px;background:#d1fae5;border-radius:var(--radius-sm);display:flex;align-items:center;justify-content:center;color:#047857;font-size:1rem;flex-shrink:0;}
.autofill-title{font-size:.78rem;font-weight:700;color:#065f46;}
.autofill-chips{display:flex;gap:6px;flex-wrap:wrap;margin-top:2px;}
.autofill-chip{display:inline-flex;align-items:center;gap:4px;padding:2px 8px;background:white;border:1px solid #a7f3d0;border-radius:20px;font-size:.7rem;font-weight:600;color:#047857;}
.autofill-chip i{font-size:.6rem;}

/* ═══════════════════════════════════════
   ITEMS SECTION
═══════════════════════════════════════ */
.items-section{
    margin-top:4px;padding:12px;
    background:#fafbfc;border:1.5px dashed var(--border);
    border-radius:var(--radius-md);
}
.items-table-wrapper{overflow-x:auto;border-radius:var(--radius-md);border:1px solid var(--border);margin-top:8px;}
.items-table{width:100%;border-collapse:collapse;min-width:600px;}
.items-table thead th{
    text-align:left;padding:8px 11px;font-weight:700;
    font-size:.7rem;color:var(--text-secondary);
    border-bottom:2px solid var(--border);background:var(--bg-light);
    text-transform:uppercase;letter-spacing:.04em;white-space:nowrap;
}
.items-table tbody td{padding:8px 11px;border-bottom:1px solid var(--border);font-size:.82rem;vertical-align:middle;}
.items-table tbody tr{animation:rowSlideIn .25s ease;transition:background .15s;}
.items-table tbody tr:hover{background:#f8faff;}
.items-table tbody tr:last-child td{border-bottom:none;}

/* ═══════════════════════════════════════
   SUMMARY
═══════════════════════════════════════ */
.summary-section{display:grid;grid-template-columns:repeat(4,1fr);gap:8px;margin-top:10px;}
.summary-item{
    background:var(--bg-light);border:1px solid var(--border);
    border-radius:var(--radius-sm);padding:9px 13px;
    display:flex;flex-direction:column;gap:2px;transition:var(--transition);
}
.summary-item:hover{box-shadow:var(--shadow-sm);transform:translateY(-1px);}
.summary-item.grand{
    background:linear-gradient(135deg,var(--primary-light),#dbeafe);
    border-color:var(--primary);animation:glowPulse 2s infinite;
}
.summary-label{font-size:.7rem;color:var(--text-secondary);font-weight:600;display:flex;align-items:center;gap:4px;}
.summary-value{font-size:1rem;font-weight:700;color:var(--text-primary);}
.summary-item.grand .summary-value{color:var(--primary-dark);}

/* ═══════════════════════════════════════
   GRID PANEL
═══════════════════════════════════════ */
.grid-panel{background:var(--white);border:1px solid var(--border);border-radius:var(--radius-lg);box-shadow:var(--shadow-md);overflow:hidden;animation:fadeInUp .5s ease .15s both;}
.grid-header{padding:12px 18px;border-bottom:1px solid var(--border);display:flex;justify-content:space-between;align-items:center;background:linear-gradient(135deg,#f8fafc,#f1f5f9);flex-wrap:wrap;gap:8px;}
.grid-header-left{display:flex;align-items:center;gap:10px;}
.grid-toolbar{display:flex;align-items:center;gap:7px;flex-wrap:wrap;}
.search-bar{display:flex;align-items:center;gap:6px;background:var(--white);border:1.5px solid var(--border);border-radius:var(--radius-sm);padding:5px 10px;transition:var(--transition);}
.search-bar:focus-within{border-color:var(--primary);box-shadow:0 0 0 3px rgba(59,130,246,.1);}
.search-bar input{border:none;outline:none;font-size:.86rem;background:transparent;width:190px;color:var(--text-primary);}
.search-bar i{color:var(--text-secondary);font-size:.8rem;}
.grid-wrapper{overflow-x:auto;}
.grid-view{width:100%;border-collapse:collapse;min-width:700px;}
.grid-view thead th{background:var(--bg-light);padding:10px 13px;text-align:left;font-size:.73rem;font-weight:700;color:var(--text-secondary);border-bottom:2px solid var(--border);text-transform:uppercase;letter-spacing:.04em;white-space:nowrap;}
.grid-view thead th i{margin-right:4px;font-size:.66rem;}
.grid-view tbody td{padding:10px 13px;border-bottom:1px solid var(--border);font-size:.86rem;vertical-align:middle;}
.grid-view tbody tr{transition:background .15s;animation:rowSlideIn .25s ease;}
.grid-view tbody tr:hover{background:var(--bg-light);}
.grid-view tbody tr:last-child td{border-bottom:none;}
.purchase-num{font-family:monospace;font-weight:700;color:var(--primary);background:var(--primary-light);padding:2px 7px;border-radius:4px;font-size:.78rem;}
.invoice-num {font-family:monospace;font-weight:600;color:var(--purple);background:var(--purple-light);padding:2px 7px;border-radius:4px;font-size:.76rem;}
.action-btns{display:flex;gap:4px;flex-wrap:wrap;}

/* ═══════════════════════════════════════
   BADGE / ALERT
═══════════════════════════════════════ */
.badge{display:inline-flex;align-items:center;gap:4px;padding:3px 9px;border-radius:20px;font-size:.68rem;font-weight:700;letter-spacing:.02em;animation:badgePop .3s ease;}
.badge-success{background:var(--success-light);color:var(--success-dark);}
.badge-info   {background:var(--info-light);color:#0e7490;}
.badge-primary{background:var(--primary-light);color:var(--primary-dark);}
.badge-warning{background:var(--warning-light);color:#92400e;}

.alert{padding:9px 14px;border-radius:var(--radius-sm);margin-bottom:10px;display:flex;align-items:flex-start;gap:8px;animation:fadeInUp .3s ease;font-size:.84rem;font-weight:500;}
.alert i{margin-top:1px;flex-shrink:0;}
.alert-success{background:var(--success-light);color:#065f46;border:1px solid #a7f3d0;}
.alert-error  {background:var(--danger-light); color:#991b1b;border:1px solid #fecaca;}
.alert-warning{background:var(--warning-light);color:#92400e;border:1px solid #fde68a;}
.alert-info   {background:var(--info-light);   color:#0e7490;border:1px solid #a5f3fc;}

/* ═══════════════════════════════════════
   MODAL
═══════════════════════════════════════ */
.modal-overlay{display:none;position:fixed;inset:0;z-index:1050;background:rgba(15,23,42,.55);backdrop-filter:blur(3px);animation:fadeIn .2s;align-items:flex-start;justify-content:center;padding:36px 16px;overflow-y:auto;}
.modal-overlay.active{display:flex;}
.modal-box{background:var(--white);border-radius:var(--radius-lg);box-shadow:var(--shadow-lg);width:100%;max-width:820px;animation:slideInDown .35s cubic-bezier(.34,1.56,.64,1);position:relative;overflow:hidden;}
.modal-box.modal-sm{max-width:460px;}
.modal-box.modal-lg{max-width:980px;}
.modal-header{padding:16px 20px;border-bottom:1px solid var(--border);display:flex;justify-content:space-between;align-items:center;}
.modal-header-left{display:flex;align-items:center;gap:10px;}
.modal-header-icon{width:34px;height:34px;border-radius:var(--radius-sm);display:flex;align-items:center;justify-content:center;font-size:.92rem;}
.modal-header h3{margin:0;font-size:1rem;font-weight:700;color:var(--text-primary);}
.modal-close{width:28px;height:28px;border:none;background:var(--bg-light);border-radius:50%;cursor:pointer;display:flex;align-items:center;justify-content:center;color:var(--text-secondary);font-size:.92rem;transition:var(--transition);}
.modal-close:hover{background:var(--danger-light);color:var(--danger);transform:rotate(90deg);}
.modal-body  {padding:20px;}
.modal-footer{padding:12px 20px;border-top:1px solid var(--border);display:flex;gap:8px;justify-content:flex-end;background:var(--bg-light);}
.detail-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:9px;margin-bottom:14px;}
.detail-item{padding:9px 11px;background:var(--bg-light);border-radius:var(--radius-sm);border:1px solid var(--border);}
.detail-item-label{font-size:.68rem;font-weight:600;color:var(--text-secondary);text-transform:uppercase;letter-spacing:.04em;margin-bottom:2px;display:flex;align-items:center;gap:4px;}
.detail-item-value{font-size:.88rem;font-weight:600;color:var(--text-primary);}

/* ═══════════════════════════════════════
   FILE UPLOAD
═══════════════════════════════════════ */
.file-upload-zone{border:2px dashed var(--primary);border-radius:var(--radius-md);padding:16px;text-align:center;cursor:pointer;transition:var(--transition);background:var(--primary-light);position:relative;}
.file-upload-zone:hover,.file-upload-zone.dragover{background:#dbeafe;border-color:var(--primary-dark);transform:scale(1.01);}
.file-upload-zone input[type="file"]{position:absolute;inset:0;opacity:0;cursor:pointer;width:100%;height:100%;}
.file-upload-icon{font-size:1.8rem;color:var(--primary);margin-bottom:5px;animation:pulse 2s infinite;}
.file-upload-text{font-size:.86rem;font-weight:600;color:var(--primary-dark);}
.file-upload-sub {font-size:.73rem;color:var(--text-secondary);margin-top:2px;}
.file-preview-list{margin-top:6px;display:flex;flex-direction:column;gap:5px;}
.file-preview-item{display:flex;align-items:center;gap:8px;padding:5px 9px;background:var(--white);border:1px solid var(--border);border-radius:var(--radius-sm);font-size:.76rem;animation:slideInRight .25s ease;}
.file-preview-img{width:34px;height:34px;object-fit:cover;border-radius:4px;border:1px solid var(--border);}
.file-preview-item .remove-file{margin-left:auto;color:var(--danger);cursor:pointer;font-size:.84rem;transition:var(--transition);}
.file-preview-item .remove-file:hover{transform:scale(1.2);}

/* ═══════════════════════════════════════
   MISC
═══════════════════════════════════════ */
.spinner{display:inline-block;width:20px;height:20px;border:3px solid var(--border);border-top-color:var(--primary);border-radius:50%;animation:spin .7s linear infinite;vertical-align:middle;margin-right:6px;}
.empty-state{text-align:center;padding:36px 18px;color:var(--text-secondary);}
.empty-state i{font-size:2.4rem;opacity:.3;margin-bottom:9px;display:block;}
.empty-state p{font-size:.88rem;}
.loading-row td{text-align:center;padding:28px;color:var(--text-secondary);}
[data-tooltip]{position:relative;}
[data-tooltip]::before{content:attr(data-tooltip);position:absolute;bottom:calc(100% + 5px);left:50%;transform:translateX(-50%);background:#1e293b;color:white;padding:4px 9px;border-radius:4px;font-size:.68rem;white-space:nowrap;pointer-events:none;opacity:0;transition:opacity .2s;z-index:100;}
[data-tooltip]:hover::before{opacity:1;}

/* ═══════════════════════════════════════
   RESPONSIVE
═══════════════════════════════════════ */
@media(max-width:1200px){.fg-6{grid-template-columns:repeat(3,1fr);}.fg-5{grid-template-columns:repeat(3,1fr);}.fg-4{grid-template-columns:repeat(2,1fr);}}
@media(max-width:1024px){.stats-bar{grid-template-columns:repeat(2,1fr);}.summary-section{grid-template-columns:repeat(2,1fr);}.fg-3{grid-template-columns:repeat(2,1fr);}.detail-grid{grid-template-columns:repeat(2,1fr);}}
@media(max-width:768px){
    .page-header{flex-direction:column;align-items:flex-start;gap:10px;padding:13px;}
    .header-actions{width:100%;}
    .header-actions .btn{flex:1;justify-content:center;}
    .stats-bar{grid-template-columns:1fr 1fr;gap:7px;}
    .form-grid,.fg-2,.fg-3,.fg-4,.fg-5,.fg-6{grid-template-columns:1fr;}
    .summary-section{grid-template-columns:repeat(2,1fr);}
    .detail-grid{grid-template-columns:1fr;}
    .grid-toolbar{flex-direction:column;align-items:stretch;}
    .search-bar input{width:100%;}.search-bar{flex:1;}
    .action-btns .btn-sm{font-size:0;}.action-btns .btn-sm i{font-size:.8rem;}
    .modal-box{margin:0;border-radius:var(--radius-md) var(--radius-md) 0 0;}
    .modal-overlay{align-items:flex-end;padding:0;}
}
@media(max-width:480px){
    .stats-bar{grid-template-columns:1fr;}
    .summary-section{grid-template-columns:1fr;}
    .page-header h2{font-size:1.05rem;}
    .items-table thead{display:none;}
    .items-table tbody tr{display:block;padding:7px;border:1px solid var(--border);border-radius:var(--radius-sm);margin-bottom:5px;}
    .items-table tbody td{display:flex;justify-content:space-between;border:none;padding:3px 5px;font-size:.76rem;}
    .items-table tbody td::before{content:attr(data-label);font-weight:700;color:var(--text-secondary);}
}

/* ═══════════════════════════════════════
   PRINT
═══════════════════════════════════════ */
@media print{
    .page-header,.stats-bar,.header-actions,.btn,.modal-overlay,
    .file-upload-zone,.file-preview-list,.sec-div:last-child,.form-body>div:last-child{display:none!important;}
    .form-panel,.grid-panel{box-shadow:none!important;border:1px solid #d1d5db!important;}
    .grid-view thead th{background:#eff6ff!important;padding:6px 8px!important;border:1px solid #1d4ed8!important;font-size:9px!important;}
    .grid-view tbody td{padding:5px 8px!important;border:1px solid #d1d5db!important;font-size:9px!important;}
    .grid-view th:last-child,.grid-view td:last-child{display:none!important;}
    .print-header{display:block!important;}
}
.print-header{display:none;text-align:center;margin-bottom:14px;padding-bottom:8px;border-bottom:2px solid #1d4ed8;}
.print-header h2{margin:0 0 2px;font-size:15px;color:#1d4ed8;}
.print-header p {margin:0;font-size:9px;color:#6b7280;}
</style>

<!-- ════════════════ PAGE HEADER ════════════════ -->
<div class="page-header">
    <div class="page-header-left">
        <div class="page-header-icon"><i class="fas fa-shopping-cart"></i></div>
        <div>
            <h2><i class="fas fa-store-alt" style="margin-right:7px;opacity:.85;"></i>Purchase Master</h2>
            <p>Manage purchase orders, items &amp; supplier invoices</p>
        </div>
    </div>
    <div class="header-actions">
        <button type="button" class="btn btn-light btn-sm" onclick="openPOSModal()" data-tooltip="Barcode Scan">
            <i class="fas fa-barcode"></i><span>POS Mode</span>
        </button>
        <button type="button" class="btn btn-warning btn-sm" onclick="openScanModal()" data-tooltip="Scan Document">
            <i class="fas fa-camera"></i><span>Scan Doc</span>
        </button>
        <asp:Button ID="btnAddNew" runat="server" Text="＋ New Purchase" CssClass="btn btn-primary btn-sm" OnClick="btnAddNew_Click" />
    </div>
</div>

<!-- ════════════════ STATS BAR ════════════════ -->
<div class="stats-bar">
    <div class="stat-card">
        <div class="stat-icon blue"><i class="fas fa-receipt"></i></div>
        <div><div class="stat-label">Total Orders</div>
             <div class="stat-value"><asp:Label ID="lblStatOrders" runat="server" Text="0"></asp:Label></div></div>
    </div>
    <div class="stat-card">
        <div class="stat-icon green"><i class="fas fa-rupee-sign"></i></div>
        <div><div class="stat-label">Total Value</div>
             <div class="stat-value">₹<asp:Label ID="lblStatValue" runat="server" Text="0"></asp:Label></div></div>
    </div>
    <div class="stat-card">
        <div class="stat-icon amber"><i class="fas fa-boxes"></i></div>
        <div><div class="stat-label">Total Items</div>
             <div class="stat-value"><asp:Label ID="lblStatItems" runat="server" Text="0"></asp:Label></div></div>
    </div>
    <div class="stat-card">
        <div class="stat-icon purple"><i class="fas fa-truck"></i></div>
        <div><div class="stat-label">Suppliers</div>
             <div class="stat-value"><asp:Label ID="lblStatSuppliers" runat="server" Text="0"></asp:Label></div></div>
    </div>
</div>

<!-- ════════════════ ALERT ════════════════ -->
<asp:Label ID="lblMessage" runat="server" Text="" Visible="false" CssClass="alert"></asp:Label>

<!-- ════════════════ PURCHASE FORM PANEL ════════════════ -->
<asp:Panel ID="pnlForm" runat="server" CssClass="form-panel" Visible="false">
    <div class="form-header">
        <div class="form-header-left">
            <div class="form-header-icon"><i class="fas fa-file-invoice"></i></div>
            <h3><asp:Label ID="lblFormTitle" runat="server" Text="Add New Purchase"></asp:Label></h3>
        </div>
        <asp:Button ID="btnCancel" runat="server" Text="✕" CssClass="modal-close" OnClick="btnCancel_Click" style="font-size:1rem;" />
    </div>

    <div class="form-body">

        <!-- ── Section 1 : Purchase Information (6 fields in one compact row) ── -->
        <div class="sec-div">
            <div class="sec-div-icon"><i class="fas fa-info-circle"></i></div>
            <span class="sec-div-text">Purchase Information</span>
            <div class="sec-div-line"></div>
        </div>

        <div class="form-grid fg-6">
            <!-- Purchase No -->
            <div class="form-group">
                <label><i class="fas fa-barcode"></i> Purchase No <span class="required">*</span></label>
                <div class="input-group">
                    <i class="input-icon fas fa-barcode"></i>
                    <asp:TextBox ID="txtPurchaseNumber" runat="server" CssClass="form-control readonly-field" ReadOnly="true"></asp:TextBox>
                </div>
            </div>
            <!-- Invoice No -->
            <div class="form-group">
                <label><i class="fas fa-file-invoice-dollar"></i> Invoice No</label>
                <div class="input-group">
                    <i class="input-icon fas fa-file-alt"></i>
                    <asp:TextBox ID="txtInvoiceNumber" runat="server" CssClass="form-control" placeholder="e.g. INV-2024-001"></asp:TextBox>
                </div>
            </div>
            <!-- Purchase Date -->
            <div class="form-group">
                <label><i class="fas fa-calendar-alt"></i> Purchase Date <span class="required">*</span></label>
                <div class="input-group">
                    <i class="input-icon fas fa-calendar"></i>
                    <asp:TextBox ID="txtPurchaseDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvDate" runat="server" ControlToValidate="txtPurchaseDate"
                    CssClass="validator-msg" ErrorMessage="⚠ Date required" Display="Dynamic" />
            </div>
            <!-- Supplier -->
            <div class="form-group">
                <label><i class="fas fa-truck"></i> Supplier <span class="required">*</span></label>
                <asp:DropDownList ID="ddlSupplier" runat="server" CssClass="form-select">
                    <asp:ListItem Value="">-- Select Supplier --</asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvSupplier" runat="server" ControlToValidate="ddlSupplier"
                    CssClass="validator-msg" ErrorMessage="⚠ Supplier required" Display="Dynamic" />
            </div>
            <!-- Payment Mode -->
            <div class="form-group">
                <label><i class="fas fa-credit-card"></i> Payment Mode</label>
                <asp:DropDownList ID="ddlPaymentMode" runat="server" CssClass="form-select">
                    <asp:ListItem Value="">-- Mode --</asp:ListItem>
                    <asp:ListItem Value="Cash">Cash</asp:ListItem>
                    <asp:ListItem Value="Credit">Credit</asp:ListItem>
                    <asp:ListItem Value="Cheque">Cheque</asp:ListItem>
                    <asp:ListItem Value="Online">Online</asp:ListItem>
                </asp:DropDownList>
            </div>
            <!-- Remarks -->
            <div class="form-group">
                <label><i class="fas fa-comment-alt"></i> Remarks</label>
                <asp:TextBox ID="txtRemarks" runat="server" CssClass="form-control" placeholder="Optional notes…"></asp:TextBox>
            </div>
        </div>

        <!-- ── Section 2 : Invoice / Document Scan ── -->
        <div class="sec-div">
            <div class="sec-div-icon"><i class="fas fa-camera"></i></div>
            <span class="sec-div-text">Invoice / Document Scan</span>
            <div class="sec-div-line"></div>
        </div>

        <div class="form-grid fg-2">
            <div>
                <div class="file-upload-zone" id="dropZone" ondragover="handleDragOver(event)" ondrop="handleFileDrop(event)" ondragleave="handleDragLeave(event)">
                    <input type="file" id="fileInvoiceScan" accept="image/*,.pdf" multiple onchange="handleFileSelect(event)" />
                    <div class="file-upload-icon"><i class="fas fa-cloud-upload-alt"></i></div>
                    <div class="file-upload-text">Drop invoice / image here or <u>Browse</u></div>
                    <div class="file-upload-sub">JPG · PNG · PDF &nbsp;• Max 5 MB each</div>
                </div>
                <div class="file-preview-list" id="filePreviewList"></div>
            </div>
            <div id="scannedImageContainer" style="display:none;">
                <div style="padding:10px;background:var(--bg-light);border:1px solid var(--border);border-radius:var(--radius-md);height:100%;min-height:100px;display:flex;flex-direction:column;gap:7px;">
                    <div style="font-size:.76rem;font-weight:600;color:var(--text-secondary);display:flex;align-items:center;gap:5px;">
                        <i class="fas fa-images" style="color:var(--primary);"></i> Attached Files
                    </div>
                    <div id="attachedFilesGrid" style="display:flex;flex-wrap:wrap;gap:5px;"></div>
                    <div style="margin-top:auto;display:flex;gap:6px;">
                        <button type="button" class="btn btn-info btn-sm" onclick="viewAttachedFile()"><i class="fas fa-eye"></i> View</button>
                        <button type="button" class="btn btn-success btn-sm" onclick="downloadAttachedFile()"><i class="fas fa-download"></i> Save</button>
                    </div>
                </div>
            </div>
        </div>

        <!-- ── Section 3 : Purchase Items (No Category — item auto-fills UOM / GST / Weight) ── -->
        <div class="sec-div" style="margin-top:12px;">
            <div class="sec-div-icon"><i class="fas fa-boxes"></i></div>
            <span class="sec-div-text">Purchase Items</span>
            <div class="sec-div-line"></div>
            <span style="font-size:.7rem;color:var(--text-secondary);white-space:nowrap;">
                <i class="fas fa-magic" style="color:var(--success);"></i> Select an item — UOM, GST &amp; Weight auto-fill
            </span>
        </div>

        <div class="items-section">

            <!-- Auto-fill confirmation card (shown after item selection) -->
            <div class="autofill-card" id="autofillCard">
                <div class="autofill-icon"><i class="fas fa-magic"></i></div>
                <div>
                    <div class="autofill-title">Auto-filled from Item Master</div>
                    <div class="autofill-chips" id="autofillChips"></div>
                </div>
            </div>

            <!-- Item entry row : Item | Qty | UOM(auto) | Weight(auto) | GST(auto) | Price -->
            <div class="form-grid fg-6" style="align-items:end;">
                <!-- Item Name -->
                <div class="form-group">
                    <label>
                        <i class="fas fa-box"></i> Item Name <span class="required">*</span>
                    </label>
                    <asp:DropDownList ID="ddlItem" runat="server" CssClass="form-select" onchange="onItemChange(this)">
                        <asp:ListItem Value="">-- Select Item --</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvItem" runat="server" ControlToValidate="ddlItem"
                        CssClass="validator-msg" ErrorMessage="⚠ Item required" Display="Dynamic" />
                </div>
                <!-- Quantity -->
                <div class="form-group">
                    <label><i class="fas fa-sort-numeric-up"></i> Qty <span class="required">*</span></label>
                    <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" TextMode="Number"
                        Text="1" min="1" onchange="calculateTotal()" onkeyup="calculateTotal()"></asp:TextBox>
                </div>
                <!-- UOM (auto) -->
                <div class="form-group">
                    <label>
                        <i class="fas fa-ruler"></i> UOM
                        <span class="auto-tag" id="uomAutoTag" style="display:none;"><i class="fas fa-magic"></i> Auto</span>
                    </label>
                    <asp:DropDownList ID="ddlUOM" runat="server" CssClass="form-select">
                        <asp:ListItem Value="">-- UOM --</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <!-- Weight KG (auto) -->
                <div class="form-group">
                   <%-- <label>
                        <i class="fas fa-weight"></i> Weight (KG)
                        <span class="auto-tag" id="kgAutoTag" style="display:none;"><i class="fas fa-magic"></i> Auto</span>
                    </label>--%>
                    <div class="input-group">
                        <i class="input-icon fas fa-weight-hanging"></i>
                        <asp:TextBox ID="txtWeightKG" runat="server" CssClass="form-control" Visible="false" TextMode="Number"
                            step="0.001" placeholder="0.000" onchange="calculateTotal()" onkeyup="calculateTotal()"></asp:TextBox>
                    </div>
                </div>
                <!-- GST Rate (auto) -->
                <div class="form-group">
                    <label>
                        <i class="fas fa-percent"></i> GST Rate <span class="required">*</span>
                        <span class="auto-tag" id="gstAutoTag" style="display:none;"><i class="fas fa-magic"></i> Auto</span>
                    </label>
                    <asp:DropDownList ID="ddlGSTRate" runat="server" CssClass="form-select" onchange="calculateTotal()">
                        <asp:ListItem Value="">-- GST % --</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <!-- Price -->
                <div class="form-group">
                    <label><i class="fas fa-rupee-sign"></i> Price/Unit <span class="required">*</span></label>
                    <div class="input-group">
                        <i class="input-icon fas fa-rupee-sign"></i>
                        <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" TextMode="Number"
                            step="0.01" placeholder="0.00" onchange="calculateTotal()" onkeyup="calculateTotal()"></asp:TextBox>
                    </div>
                </div>
            </div>

            <!-- Total + Add -->
            <div class="form-grid fg-2" style="align-items:end;margin-top:6px;">
                <div class="form-group">
                    <label><i class="fas fa-calculator"></i> Total Amount (incl. GST)</label>
                    <div class="input-group">
                        <i class="input-icon fas fa-rupee-sign"></i>
                        <asp:TextBox ID="txtTotalAmount" runat="server" CssClass="form-control readonly-field" ReadOnly="true"></asp:TextBox>
                    </div>
                </div>
                <div style="display:flex;gap:8px;align-items:flex-end;">
                    <asp:Button ID="btnAddItem" runat="server" Text="＋ Add Item" CssClass="btn btn-success" OnClick="btnAddItem_Click" />
                    <button type="button" class="btn btn-light btn-sm" onclick="openPOSModal()">
                        <i class="fas fa-barcode"></i> Scan
                    </button>
                </div>
            </div>

            <!-- Items GridView -->
            <div class="items-table-wrapper">
                <asp:GridView ID="gvPurchaseItems" runat="server" AutoGenerateColumns="false"
                    CssClass="items-table" OnRowCommand="gvPurchaseItems_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="LineNo"        HeaderText="#"        ItemStyle-Width="30px" />
                        <asp:BoundField DataField="ItemName"      HeaderText="Item"     />
                        <asp:BoundField DataField="Quantity"      HeaderText="Qty"      ItemStyle-Width="50px" />
                        <asp:BoundField DataField="UOMName"       HeaderText="UOM"      ItemStyle-Width="60px" />
                        <asp:BoundField DataField="WeightKG"      HeaderText="Wt(KG)"   DataFormatString="{0:N3}" ItemStyle-Width="70px" />
                        <asp:BoundField DataField="Price"         HeaderText="Price"    DataFormatString="{0:N2}" ItemStyle-Width="80px" />
                        <asp:BoundField DataField="TotalAmount"   HeaderText="Amount"   DataFormatString="{0:N2}" ItemStyle-Width="85px" />
                        <asp:BoundField DataField="GSTPercentage" HeaderText="GST %"    ItemStyle-Width="55px" />
                        <asp:BoundField DataField="GSTAmount"     HeaderText="GST Amt"  DataFormatString="{0:N2}" ItemStyle-Width="75px" />
                        <asp:TemplateField HeaderText="Remove" ItemStyle-Width="60px">
                            <ItemTemplate>
                                <asp:Button ID="btnRemoveItem" runat="server"
                                    CommandName="Remove"
                                    CommandArgument='<%# Eval("LineNo") %>'
                                    Text="✕" CssClass="btn btn-danger btn-xs"
                                    OnClientClick="return confirm('Remove this item?');" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataTemplate>
                        <div class="empty-state">
                            <i class="fas fa-box-open"></i>
                            <p>No items added yet.<br/>Select an item above and click <strong>＋ Add Item</strong>.</p>
                        </div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </div>
        </div><!-- /items-section -->

        <!-- Summary -->
        <div class="summary-section">
            <div class="summary-item">
                <span class="summary-label"><i class="fas fa-list-ol"></i> Total Items</span>
                <span class="summary-value"><asp:Label ID="lblTotalItems" runat="server" Text="0"></asp:Label></span>
            </div>
            <div class="summary-item">
                <span class="summary-label"><i class="fas fa-rupee-sign"></i> Subtotal</span>
                <span class="summary-value">₹<asp:Label ID="lblSubtotal" runat="server" Text="0.00"></asp:Label></span>
            </div>
            <div class="summary-item">
                <span class="summary-label"><i class="fas fa-percent"></i> Total GST</span>
                <span class="summary-value">₹<asp:Label ID="lblTotalGST" runat="server" Text="0.00"></asp:Label></span>
            </div>
            <div class="summary-item grand">
                <span class="summary-label"><i class="fas fa-check-circle"></i> Grand Total</span>
                <span class="summary-value">₹<asp:Label ID="lblGrandTotal" runat="server" Text="0.00"></asp:Label></span>
            </div>
        </div>

        <!-- Form Actions -->
        <div style="display:flex;gap:8px;margin-top:14px;flex-wrap:wrap;">
            <asp:Button ID="btnSave" runat="server" Text="💾 Save Purchase" CssClass="btn btn-primary btn-lg" OnClick="btnSave_Click" />
            <asp:Button ID="btnCancelForm" runat="server" Text="Cancel" CssClass="btn btn-light" OnClick="btnCancel_Click" />
            <button type="button" class="btn btn-info btn-sm" onclick="window.print()" style="margin-left:auto;">
                <i class="fas fa-print"></i> Print
            </button>
        </div>

    </div><!-- /form-body -->
</asp:Panel>

<!-- ════════════════ GRID PANEL ════════════════ -->
<asp:Panel ID="pnlGrid" runat="server" CssClass="grid-panel">
    <div class="print-header">
        <h2>Purchase Orders</h2>
        <p>Generated: <script>document.write(new Date().toLocaleDateString())</script></p>
    </div>
    <div class="grid-header">
        <div class="grid-header-left">
            <div style="width:32px;height:32px;background:var(--primary-light);border-radius:var(--radius-sm);display:flex;align-items:center;justify-content:center;color:var(--primary);font-size:.88rem;">
                <i class="fas fa-list"></i>
            </div>
            <div>
                <div style="font-weight:700;font-size:.92rem;color:var(--text-primary);">Purchase Orders</div>
                <div style="font-size:.72rem;color:var(--text-secondary);">All recorded purchase transactions</div>
            </div>
        </div>
        <div class="grid-toolbar">
            <div class="search-bar">
                <i class="fas fa-search"></i>
                <input type="text" id="searchInput" placeholder="Search purchases…" oninput="filterGrid(this.value)" />
            </div>
            <button type="button" class="btn btn-light btn-sm" onclick="exportToCSV()" data-tooltip="Export CSV">
                <i class="fas fa-file-csv"></i> Export
            </button>
            <button type="button" class="btn btn-light btn-sm" onclick="window.print()" data-tooltip="Print">
                <i class="fas fa-print"></i>
            </button>
        </div>
    </div>
    <div class="grid-wrapper">
        <asp:GridView ID="gvPurchases" runat="server" AutoGenerateColumns="false" CssClass="grid-view"
            OnRowCommand="gvPurchases_RowCommand" OnRowEditing="gvPurchases_RowEditing"
            OnRowDataBound="gvPurchases_RowDataBound">
            <Columns>
                <asp:BoundField DataField="PurchaseId"   HeaderText="ID" ItemStyle-CssClass="purchase-num" />
                <asp:TemplateField HeaderText="Purchase No">
                    <HeaderTemplate><i class="fas fa-barcode"></i> Purchase No</HeaderTemplate>
                    <ItemTemplate><span class="purchase-num"><%# Eval("PurchaseNumber") %></span></ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Invoice No">
                    <HeaderTemplate><i class="fas fa-file-invoice"></i> Invoice No</HeaderTemplate>
                    <ItemTemplate><span class="invoice-num"><%# Eval("InvoiceNumber") %></span></ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="PurchaseDate" HeaderText="Date"     DataFormatString="{0:dd/MM/yyyy}" />
                <asp:BoundField DataField="SupplierName" HeaderText="Supplier" />
                <asp:TemplateField HeaderText="Total Amt">
                    <ItemTemplate>
                        <span style="font-weight:700;color:var(--success-dark);">₹<%# string.Format("{0:N2}", Eval("TotalAmount")) %></span>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Items">
                    <ItemTemplate>
                        <span class="badge badge-info"><i class="fas fa-boxes"></i> <%# Eval("ItemCount") %></span>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <div class="action-btns">
                            <asp:Button ID="btnView"     runat="server" Text="👁 View"  CssClass="btn btn-info btn-xs"
                                CommandName="View"      CommandArgument='<%# Eval("PurchaseId") %>' />
                            <asp:Button ID="btnEdit"     runat="server" Text="✏ Edit"  CssClass="btn btn-warning btn-xs"
                                CommandName="EditRow"   CommandArgument='<%# Eval("PurchaseId") %>' />
                            <asp:Button ID="btnDownload" runat="server" Text="⬇"       CssClass="btn btn-success btn-xs"
                                CommandName="Download"  CommandArgument='<%# Eval("PurchaseId") %>' data-tooltip="Download" />
                            <asp:Button ID="btnDelete"   runat="server" Text="✕"       CssClass="btn btn-danger btn-xs"
                                CommandName="DeleteRow" CommandArgument='<%# Eval("PurchaseId") %>'
                                OnClientClick='<%# "return confirmDeleteRow(" + Eval("PurchaseId") + ");" %>' />
                        </div>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <EmptyDataTemplate>
                <div class="empty-state">
                    <i class="fas fa-shopping-cart"></i>
                    <p>No purchase orders found.<br/>Click <strong>＋ New Purchase</strong> to create one.</p>
                </div>
            </EmptyDataTemplate>
        </asp:GridView>
    </div>
</asp:Panel>

<!-- ══════ VIEW MODAL ══════ -->
<div id="viewModal" class="modal-overlay" role="dialog" aria-modal="true">
    <div class="modal-box modal-lg">
        <div class="modal-header">
            <div class="modal-header-left">
                <div class="modal-header-icon" style="background:var(--info-light);color:var(--info);"><i class="fas fa-eye"></i></div>
                <h3>Purchase Details</h3>
            </div>
            <button class="modal-close" onclick="closeModal('viewModal')"><i class="fas fa-times"></i></button>
        </div>
        <div class="modal-body" id="viewModalBody">
            <div class="detail-grid" id="viewDetailGrid"></div>
            <div class="sec-div">
                <div class="sec-div-icon"><i class="fas fa-boxes"></i></div>
                <span class="sec-div-text">Line Items</span>
                <div class="sec-div-line"></div>
            </div>
            <div class="items-table-wrapper">
                <table class="items-table" id="viewItemsTable">
                    <thead><tr><th>#</th><th>Item</th><th>Qty</th><th>UOM</th><th>Wt(KG)</th><th>Price</th><th>Amount</th><th>GST%</th><th>GST Amt</th></tr></thead>
                    <tbody id="viewItemsTbody"><tr class="loading-row"><td colspan="9"><span class="spinner"></span> Loading…</td></tr></tbody>
                </table>
            </div>
            <div id="viewSummary" style="display:none;margin-top:10px;" class="summary-section">
                <div class="summary-item"><span class="summary-label">Subtotal</span><span class="summary-value" id="vSubtotal">₹0.00</span></div>
                <div class="summary-item"><span class="summary-label">GST</span><span class="summary-value" id="vGST">₹0.00</span></div>
                <div class="summary-item grand"><span class="summary-label">Grand Total</span><span class="summary-value" id="vGrandTotal">₹0.00</span></div>
            </div>
        </div>
        <div class="modal-footer">
            <button type="button" class="btn btn-success btn-sm" onclick="downloadPDF()"><i class="fas fa-file-pdf"></i> Download PDF</button>
            <button type="button" class="btn btn-info btn-sm" onclick="printViewModal()"><i class="fas fa-print"></i> Print</button>
            <button type="button" class="btn btn-light btn-sm" onclick="closeModal('viewModal')"><i class="fas fa-times"></i> Close</button>
        </div>
    </div>
</div>

<!-- ══════ DELETE CONFIRM MODAL ══════ -->
<div id="deleteModal" class="modal-overlay" role="dialog" aria-modal="true">
    <div class="modal-box modal-sm">
        <div class="modal-header">
            <div class="modal-header-left">
                <div class="modal-header-icon" style="background:var(--danger-light);color:var(--danger);"><i class="fas fa-trash-alt"></i></div>
                <h3>Confirm Delete</h3>
            </div>
            <button class="modal-close" onclick="closeModal('deleteModal')"><i class="fas fa-times"></i></button>
        </div>
        <div class="modal-body" style="text-align:center;padding:22px;">
            <i class="fas fa-exclamation-triangle" style="font-size:2.6rem;color:var(--warning);margin-bottom:12px;display:block;animation:pulse 1s infinite;"></i>
            <p style="font-size:.93rem;font-weight:600;color:var(--text-primary);">Delete this purchase order?</p>
            <p style="font-size:.8rem;color:var(--text-secondary);">This permanently removes the purchase and all line items. This action <strong>cannot</strong> be undone.</p>
        </div>
        <div class="modal-footer" style="justify-content:center;">
            <button type="button" class="btn btn-light" onclick="closeModal('deleteModal')"><i class="fas fa-times"></i> Cancel</button>
            <button type="button" class="btn btn-danger" id="btnConfirmDelete"><i class="fas fa-trash-alt"></i> Yes, Delete</button>
        </div>
    </div>
</div>

<!-- ══════ FILE VIEWER MODAL ══════ -->
<div id="fileViewModal" class="modal-overlay" role="dialog" aria-modal="true">
    <div class="modal-box">
        <div class="modal-header">
            <div class="modal-header-left">
                <div class="modal-header-icon" style="background:var(--purple-light);color:var(--purple);"><i class="fas fa-file-image"></i></div>
                <h3 id="fileViewTitle">File Preview</h3>
            </div>
            <button class="modal-close" onclick="closeModal('fileViewModal')"><i class="fas fa-times"></i></button>
        </div>
        <div class="modal-body" id="fileViewBody" style="text-align:center;min-height:240px;display:flex;align-items:center;justify-content:center;"></div>
        <div class="modal-footer">
            <button type="button" class="btn btn-success btn-sm" id="btnFileDownload"><i class="fas fa-download"></i> Download</button>
            <button type="button" class="btn btn-light btn-sm" onclick="closeModal('fileViewModal')"><i class="fas fa-times"></i> Close</button>
        </div>
    </div>
</div>

<!-- ══════ POS / BARCODE MODAL ══════ -->
<div id="posModal" class="modal-overlay" role="dialog" aria-modal="true">
    <div class="modal-box modal-sm">
        <div class="modal-header">
            <div class="modal-header-left">
                <div class="modal-header-icon" style="background:#1e293b;color:#a5b4fc;"><i class="fas fa-barcode"></i></div>
                <h3>POS / Barcode Mode</h3>
            </div>
            <button class="modal-close" onclick="closeModal('posModal')"><i class="fas fa-times"></i></button>
        </div>
        <div class="modal-body">
            <div style="background:linear-gradient(135deg,#1e293b,#0f172a);border-radius:var(--radius-md);padding:14px;display:flex;align-items:center;gap:12px;flex-wrap:wrap;margin-bottom:12px;">
                <div style="width:36px;height:36px;background:rgba(99,102,241,.3);border-radius:var(--radius-sm);display:flex;align-items:center;justify-content:center;color:#a5b4fc;font-size:1.05rem;"><i class="fas fa-barcode"></i></div>
                <div style="flex:1;">
                    <div style="color:white;font-weight:700;font-size:.88rem;">Barcode Scanner</div>
                    <div style="color:#94a3b8;font-size:.72rem;">Scan or type a barcode then press Enter</div>
                </div>
                <input id="posBarcodeInput" type="text" placeholder="Scan barcode…"
                    style="flex:1;min-width:150px;padding:8px 11px;background:rgba(255,255,255,.08);border:1.5px solid rgba(255,255,255,.15);border-radius:var(--radius-sm);color:white;font-size:.86rem;font-family:monospace;"
                    onkeydown="if(event.key==='Enter'){processPOSBarcode()}" />
            </div>
            <div style="text-align:center;">
                <button type="button" class="btn btn-primary" onclick="processPOSBarcode()"><i class="fas fa-search"></i> Look Up Item</button>
            </div>
        </div>
        <div class="modal-footer">
            <button type="button" class="btn btn-light" onclick="closeModal('posModal')"><i class="fas fa-times"></i> Close</button>
        </div>
    </div>
</div>

<!-- ══════ SCAN DOCUMENT MODAL ══════ -->
<div id="scanModal" class="modal-overlay" role="dialog" aria-modal="true">
    <div class="modal-box modal-sm">
        <div class="modal-header">
            <div class="modal-header-left">
                <div class="modal-header-icon" style="background:var(--warning-light);color:var(--warning);"><i class="fas fa-camera"></i></div>
                <h3>Scan Document</h3>
            </div>
            <button class="modal-close" onclick="closeModal('scanModal')"><i class="fas fa-times"></i></button>
        </div>
        <div class="modal-body">
            <video id="posCamera" style="width:100%;border-radius:var(--radius-md);display:none;" autoplay></video>
            <div id="posCameraOff" style="text-align:center;padding:18px;background:var(--bg-light);border-radius:var(--radius-md);">
                <i class="fas fa-camera" style="font-size:2.4rem;color:var(--text-secondary);display:block;margin-bottom:8px;"></i>
                <p style="color:var(--text-secondary);font-size:.84rem;">Camera not started</p>
            </div>
            <div style="display:flex;gap:7px;margin-top:10px;justify-content:center;">
                <button type="button" class="btn btn-primary btn-sm" onclick="startCamera()"><i class="fas fa-video"></i> Start</button>
                <button type="button" class="btn btn-danger btn-sm" onclick="stopCamera()"><i class="fas fa-stop"></i> Stop</button>
            </div>
            <div style="margin-top:12px;">
                <div class="file-upload-zone" ondragover="handleDragOver(event)" ondrop="handleScanDrop(event)" ondragleave="handleDragLeave(event)">
                    <input type="file" id="fileScanModal" accept="image/*,.pdf" multiple onchange="handleScanSelect(event)" />
                    <div class="file-upload-icon" style="font-size:1.5rem;"><i class="fas fa-upload"></i></div>
                    <div class="file-upload-text" style="font-size:.84rem;">Upload scanned document</div>
                    <div class="file-upload-sub">JPG · PNG · PDF • Max 5 MB</div>
                </div>
                <div id="scanPreviewContainer" style="display:none;margin-top:8px;">
                    <div id="scanPreviewGrid" style="display:flex;flex-wrap:wrap;gap:5px;"></div>
                </div>
            </div>
        </div>
        <div class="modal-footer">
            <button type="button" class="btn btn-success btn-sm" onclick="attachScannedDocs()"><i class="fas fa-paperclip"></i> Attach</button>
            <button type="button" class="btn btn-light btn-sm" onclick="closeModal('scanModal')"><i class="fas fa-times"></i> Close</button>
        </div>
    </div>
</div>

<!-- ════════════════ JAVASCRIPT ════════════════ -->
<script>
/* ─── ITEM MASTER DATA (injected by code-behind as JSON)
   Structure: { "ItemId": { uomId, uomName, weightKG, gstId, gstPct, unitPrice } }
────────────────────────────────────────────────────── */
var itemMasterData = {};
window.addEventListener('DOMContentLoaded', function () {
    var raw = document.getElementById('hdnItemMasterData');
    if (raw && raw.value) { try { itemMasterData = JSON.parse(raw.value); } catch (e) {} }
});

/* ─── AUTO-FILL when item selected ─────────────────── */
function onItemChange(sel) {
    var itemId = sel.value;
    var card   = document.getElementById('autofillCard');
    var chips  = document.getElementById('autofillChips');

    // Hide auto-tags and card if blank
    if (!itemId) {
        ['uomAutoTag','kgAutoTag','gstAutoTag'].forEach(function(id){ document.getElementById(id).style.display='none'; });
        card.classList.remove('show');
        return;
    }

    var data = itemMasterData[itemId];
    if (!data) { card.classList.remove('show'); return; }

    var chipsHtml = '';

    // ── UOM ──
    var ddlUOM = document.getElementById('<%= ddlUOM.ClientID %>');
    if (ddlUOM && data.uomId) {
        for (var i = 0; i < ddlUOM.options.length; i++) {
            if (ddlUOM.options[i].value == data.uomId) { ddlUOM.selectedIndex = i; break; }
        }
        flashEl(ddlUOM);
        document.getElementById('uomAutoTag').style.display = 'inline-flex';
        chipsHtml += '<span class="autofill-chip"><i class="fas fa-ruler"></i> UOM: ' + (data.uomName || ddlUOM.options[ddlUOM.selectedIndex].text) + '</span>';
    }

    // ── Weight KG ──
    var txtKG = document.getElementById('<%= txtWeightKG.ClientID %>');
    if (txtKG && data.weightKG !== undefined && data.weightKG !== null && data.weightKG !== '') {
        txtKG.value = data.weightKG;
        flashEl(txtKG);
        document.getElementById('kgAutoTag').style.display = 'inline-flex';
        chipsHtml += '<span class="autofill-chip"><i class="fas fa-weight"></i> KG: ' + data.weightKG + '</span>';
    }

    // ── GST Rate ──
    var ddlGST = document.getElementById('<%= ddlGSTRate.ClientID %>');
    if (ddlGST && data.gstId) {
        for (var j = 0; j < ddlGST.options.length; j++) {
            if (ddlGST.options[j].value == data.gstId) { ddlGST.selectedIndex = j; break; }
        }
        flashEl(ddlGST);
        document.getElementById('gstAutoTag').style.display = 'inline-flex';
        chipsHtml += '<span class="autofill-chip"><i class="fas fa-percent"></i> GST: ' + (data.gstPct || '') + '%</span>';
    }

    // ── Unit Price ──
    var txtPrice = document.getElementById('<%= txtPrice.ClientID %>');
    if (txtPrice && data.unitPrice && parseFloat(data.unitPrice) > 0) {
        txtPrice.value = data.unitPrice;
        flashEl(txtPrice);
        chipsHtml += '<span class="autofill-chip"><i class="fas fa-rupee-sign"></i> Price: ₹' + parseFloat(data.unitPrice).toFixed(2) + '</span>';
    }

    // Show confirmation card
    chips.innerHTML = chipsHtml;
    card.classList.add('show');

    calculateTotal();
}

function flashEl(el) {
    el.classList.remove('auto-filled');
    void el.offsetWidth;
    el.classList.add('auto-filled');
}

/* ─── TOTAL CALCULATION ─────────────────────────────── */
function calculateTotal() {
    var qty   = parseFloat(document.getElementById('<%= txtQuantity.ClientID %>').value)  || 0;
    var price = parseFloat(document.getElementById('<%= txtPrice.ClientID %>').value)     || 0;
    var gstSel = document.getElementById('<%= ddlGSTRate.ClientID %>');
    var gstPct = 0;
    if (gstSel && gstSel.selectedIndex > 0) {
        gstPct = parseFloat(gstSel.options[gstSel.selectedIndex].text) || 0;
    }
    var subtotal = qty * price;
    var total    = subtotal + (subtotal * gstPct / 100);
    var el = document.getElementById('<%= txtTotalAmount.ClientID %>');
        if (el) el.value = total.toFixed(2);
    }

    /* ─── MODALS ─────────────────────────────────────────── */
    function openModal(id) { document.getElementById(id).classList.add('active'); document.body.style.overflow = 'hidden'; }
    function closeModal(id) { document.getElementById(id).classList.remove('active'); document.body.style.overflow = ''; }
    window.addEventListener('keydown', function (e) {
        if (e.key === 'Escape') { document.querySelectorAll('.modal-overlay.active').forEach(function (m) { m.classList.remove('active'); }); document.body.style.overflow = ''; }
    });

    /* ─── DELETE CONFIRM ─────────────────────────────────── */
    function confirmDeleteRow(id) {
        openModal('deleteModal');
        document.getElementById('btnConfirmDelete').onclick = function () {
            closeModal('deleteModal');
            document.querySelectorAll('[data-delete-id="' + id + '"]').forEach(function (b) { b.click(); });
        };
        return false;
    }

    /* ─── GRID SEARCH ────────────────────────────────────── */
    function filterGrid(q) {
        q = q.toLowerCase();
        document.querySelectorAll('.grid-view tbody tr').forEach(function (tr) {
            tr.style.display = tr.innerText.toLowerCase().includes(q) ? '' : 'none';
        });
    }

    /* ─── POS MODAL ──────────────────────────────────────── */
    function openPOSModal() {
        openModal('posModal');
        setTimeout(function () { document.getElementById('posBarcodeInput').focus(); }, 100);
    }
    function processPOSBarcode() {
        var code = document.getElementById('posBarcodeInput').value.trim();
        if (!code) { alert('Please enter or scan a barcode.'); return; }
        alert('Item lookup: ' + code + '\n(Implement server-side lookup)');
    }

    /* ─── CAMERA ─────────────────────────────────────────── */
    var cameraStream = null;
    function startCamera() {
        var video = document.getElementById('posCamera');
        navigator.mediaDevices.getUserMedia({ video: true }).then(function (stream) {
            cameraStream = stream; video.srcObject = stream; video.play();
            video.style.display = 'block'; document.getElementById('posCameraOff').style.display = 'none';
        }).catch(function (err) { alert('Camera denied: ' + err.message); });
    }
    function stopCamera() {
        if (cameraStream) { cameraStream.getTracks().forEach(function (t) { t.stop(); }); cameraStream = null; }
        document.getElementById('posCamera').style.display = 'none';
        document.getElementById('posCameraOff').style.display = '';
    }

    /* ─── FILE UPLOAD ────────────────────────────────────── */
    var attachedFiles = [];
    function handleDragOver(e) { e.preventDefault(); e.currentTarget.classList.add('dragover'); }
    function handleDragLeave(e) { e.currentTarget.classList.remove('dragover'); }
    function handleFileDrop(e) { e.preventDefault(); e.currentTarget.classList.remove('dragover'); processFiles(e.dataTransfer.files, 'main'); }
    function handleFileSelect(e) { processFiles(e.target.files, 'main'); }
    function handleScanDrop(e) { e.preventDefault(); e.currentTarget.classList.remove('dragover'); processFiles(e.dataTransfer.files, 'scan'); }
    function handleScanSelect(e) { processFiles(e.target.files, 'scan'); }

    function processFiles(files, source) {
        Array.from(files).forEach(function (file) {
            if (file.size > 5 * 1024 * 1024) { alert(file.name + ' exceeds 5 MB.'); return; }
            var r = new FileReader(), fobj = { name: file.name, type: file.type, url: null };
            r.onload = function (ev) {
                fobj.url = ev.target.result;
                if (source === 'main') { attachedFiles.push(fobj); renderFilePreview(); renderAttachedGrid(); }
                else { renderScanPreview(fobj); }
            };
            r.readAsDataURL(file);
        });
    }
    function renderFilePreview() {
        document.getElementById('filePreviewList').innerHTML = attachedFiles.map(function (f, i) {
            var icon = f.type.startsWith('image/') ? '<img src="' + f.url + '" class="file-preview-img" />' : '<i class="fas fa-file-pdf" style="font-size:1.4rem;color:var(--danger);"></i>';
            return '<div class="file-preview-item">' + icon + '<div style="flex:1;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;font-weight:600;">' + f.name + '</div>'
                + '<i class="fas fa-times remove-file" onclick="removeFile(' + i + ')" title="Remove"></i></div>';
        }).join('');
    }
    function renderAttachedGrid() {
        var cont = document.getElementById('scannedImageContainer');
        var grid = document.getElementById('attachedFilesGrid');
        if (!attachedFiles.length) { cont.style.display = 'none'; return; }
        cont.style.display = 'block';
        grid.innerHTML = attachedFiles.map(function (f, i) {
            if (f.type.startsWith('image/')) return '<img src="' + f.url + '" onclick="viewFileAt(' + i + ')" style="width:50px;height:50px;object-fit:cover;border-radius:5px;border:2px solid var(--border);cursor:pointer;" title="' + f.name + '" />';
            return '<div onclick="viewFileAt(' + i + ')" style="width:50px;height:50px;display:flex;align-items:center;justify-content:center;background:var(--danger-light);border-radius:5px;cursor:pointer;border:2px solid var(--border);"><i class="fas fa-file-pdf" style="color:var(--danger);font-size:1.2rem;"></i></div>';
        }).join('');
    }
    function removeFile(i) { attachedFiles.splice(i, 1); renderFilePreview(); renderAttachedGrid(); }
    function viewAttachedFile() { if (!attachedFiles.length) { alert('No files attached.'); return; } viewFileAt(0); }
    function viewFileAt(i) {
        var f = attachedFiles[i]; if (!f) return;
        document.getElementById('fileViewTitle').textContent = f.name;
        var body = document.getElementById('fileViewBody');
        body.innerHTML = f.type.startsWith('image/')
            ? '<img src="' + f.url + '" style="max-width:100%;max-height:62vh;border-radius:var(--radius-sm);" />'
            : '<div style="padding:22px;text-align:center;"><i class="fas fa-file-pdf" style="font-size:3.2rem;color:var(--danger);"></i><p style="margin-top:9px;font-weight:600;">' + f.name + '</p><p style="color:var(--text-secondary);font-size:.8rem;">PDF preview unavailable in browser</p></div>';
        document.getElementById('btnFileDownload').onclick = function () { downloadFileAt(i); };
        openModal('fileViewModal');
    }
    function downloadAttachedFile() { if (!attachedFiles.length) { alert('No files attached.'); return; } downloadFileAt(0); }
    function downloadFileAt(i) { var f = attachedFiles[i]; if (!f) return; var a = document.createElement('a'); a.href = f.url; a.download = f.name; a.click(); }
    function renderScanPreview(fobj) {
        var grid = document.getElementById('scanPreviewGrid');
        var cont = document.getElementById('scanPreviewContainer');
        cont.style.display = 'block';
        var div = document.createElement('div');
        div.style.cssText = 'animation:successPop .3s ease;';
        div.innerHTML = fobj.type.startsWith('image/')
            ? '<img src="' + fobj.url + '" style="width:68px;height:68px;object-fit:cover;border-radius:6px;border:2px solid var(--border);" title="' + fobj.name + '" />'
            : '<div style="width:68px;height:68px;display:flex;align-items:center;justify-content:center;background:var(--danger-light);border-radius:6px;border:2px solid var(--border);"><i class="fas fa-file-pdf" style="color:var(--danger);font-size:1.7rem;"></i></div>';
        grid.appendChild(div);
    }
    function attachScannedDocs() {
        var inp = document.getElementById('fileScanModal');
        if (!inp.files.length) { alert('Please select files first.'); return; }
        processFiles(inp.files, 'main'); closeModal('scanModal');
    }
    function openScanModal() { openModal('scanModal'); }

    /* ─── EXPORT CSV ─────────────────────────────────────── */
    function exportToCSV() {
        var rows = [['ID', 'Purchase No', 'Invoice No', 'Date', 'Supplier', 'Total Amount', 'Items']];
        document.querySelectorAll('.grid-view tbody tr').forEach(function (tr) {
            if (tr.style.display === 'none') return;
            var cells = tr.querySelectorAll('td');
            if (cells.length >= 7) rows.push(Array.from(cells).slice(0, 7).map(function (c) { return c.innerText.trim(); }));
        });
        var csv = rows.map(function (r) { return r.map(function (c) { return '"' + c.replace(/"/g, '""') + '"'; }).join(','); }).join('\n');
        var a = document.createElement('a');
        a.href = URL.createObjectURL(new Blob([csv], { type: 'text/csv' }));
        a.download = 'PurchaseOrders_' + new Date().toISOString().slice(0, 10) + '.csv'; a.click();
    }

    /* ─── PRINT / DOWNLOAD PDF ───────────────────────────── */
    function printViewModal() {
        var w = window.open('', '_blank', 'width=900,height=700');
        w.document.write('<html><head><title>Purchase Details</title><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" /></head><body style="font-family:sans-serif;padding:20px;">' + document.getElementById('viewModalBody').innerHTML + '</body></html>');
        w.document.close(); w.focus(); w.print(); w.close();
    }
    function downloadPDF() {
        var content = document.getElementById('viewModalBody').innerText;
        var a = document.createElement('a');
        a.href = URL.createObjectURL(new Blob(['Purchase Order Details\n\n' + content], { type: 'text/plain' }));
        a.download = 'PurchaseOrder.txt'; a.click();
    }
</script>

<!-- Hidden field: Item master JSON (populated by code-behind) -->
<input type="hidden" id="hdnItemMasterData" runat="server" value="" />
</asp:Content>
