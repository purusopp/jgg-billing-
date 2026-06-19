<%@ Page Title="Category Master" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Category.aspx.cs" Inherits="LoanManagementSystem.Category" %>


<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet" />
<style>
  .page-header {
    display: flex; align-items: center; justify-content: space-between; gap: 1rem; margin-bottom: 1rem;
  }
  .page-header h2 { display: flex; align-items: center; gap: .75rem; margin: 0; }
  .page-header h2 i { color: #4f46e5; }

  .btn { display: inline-flex; align-items: center; gap: .5rem; border: none; border-radius: .5rem; padding: .6rem .9rem; cursor: pointer; font-weight: 600; }
  .btn-primary { background: #4f46e5; color: #fff; }
  .btn-secondary { background: #e5e7eb; color: #111827; }
  .btn-danger { background: #ef4444; color: #fff; }
  .btn-warning { background: #f59e0b; color: #111827; }
  .btn-icon { padding: .4rem .55rem; border-radius: .45rem; }
  .form-actions { display: flex; gap: .5rem; flex-wrap: wrap; }

  .card {
    background: #fff; border-radius: 14px; border: 1px solid #e5e7eb; box-shadow: 0 8px 25px rgba(0,0,0,.05);
  }
  .card-header {
    display: flex; align-items: center; justify-content: space-between; gap: .75rem; padding: 1rem 1.25rem; border-bottom: 1px solid #e5e7eb; background: #f9fafb;
  }
  .card-title { display: flex; align-items: center; gap: .6rem; margin: 0; font-size: 1.05rem; color: #111827; font-weight: 700; }
  .card-title i { color: #4f46e5; }
  .card-body { padding: 1.25rem; }
  .form-row { display: grid; grid-template-columns: repeat(12, 1fr); gap: 1rem; }
  .col-3 { grid-column: span 3; }
  .col-4 { grid-column: span 4; }
  .col-6 { grid-column: span 6; }
  .col-8 { grid-column: span 8; }
  .col-12 { grid-column: span 12; }
  .form-group { display: flex; flex-direction: column; gap: .4rem; }
  .form-group label { font-weight: 600; color: #374151; display: flex; align-items: center; gap: .5rem; }
  .form-control, select, textarea {
    width: 100%; border: 1px solid #e5e7eb; border-radius: .5rem; padding: .55rem .7rem; outline: none;
  }
  .form-control:focus, select:focus, textarea:focus { border-color: #4f46e5; box-shadow: 0 0 0 3px rgba(79,70,229,.12); }
  textarea { min-height: 110px; resize: vertical; }

  .grid-container { margin-top: 1rem; }
  .table { width: 100%; border-collapse: separate; border-spacing: 0; }
  .table th, .table td { padding: .75rem .85rem; border-bottom: 1px solid #e5e7eb; text-align: left; vertical-align: top; }
  .table th { background: #f9fafb; font-weight: 700; color: #111827; position: sticky; top: 0; z-index: 1; }
  .status-badge { display: inline-flex; align-items: center; gap: .35rem; padding: .25rem .5rem; border-radius: .5rem; font-size: .75rem; font-weight: 700; }
  .status-active { background: rgba(16,185,129,.1); color: #065f46; }
  .status-inactive { background: rgba(239,68,68,.1); color: #7f1d1d; }
  .action-buttons { display: inline-flex; gap: .4rem; }
  .alert { padding: .75rem 1rem; border-radius: .5rem; margin-bottom: 1rem; }
  .alert-success { background: rgba(16,185,129,.1); border: 1px solid rgba(16,185,129,.3); color: #065f46; }
  .alert-danger { background: rgba(239,68,68,.1); border: 1px solid rgba(239,68,68,.3); color: #7f1d1d; }
  .text-danger { color: #ef4444; }

  @media (max-width: 768px) {
    .form-row { grid-template-columns: 1fr; }
    .col-3,.col-4,.col-6,.col-8,.col-12 { grid-column: span 1; }
    .page-header { flex-direction: column; align-items: flex-start; }
  }
</style>
  <div class="page-header">
    <h2><i class="fas fa-list"></i> Category Master</h2>
    <asp:Button ID="btnAddNew" runat="server" Text="Add New" CssClass="btn btn-primary"
      OnClick="btnAddNew_Click" />
  </div>

  <!-- Form Card -->
  <asp:Panel ID="pnlForm" runat="server" CssClass="card" Visible="false">
    <div class="card-header">
      <h3 class="card-title"><i class="fas fa-pen-to-square"></i> Category Details</h3>
      <div class="form-actions">
        <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-primary" OnClick="btnSave_Click" />
        <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="btn btn-warning" OnClick="btnUpdate_Click" Visible="false" />
        <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary" OnClick="btnCancel_Click" CausesValidation="false" />
      </div>
    </div>
    <div class="card-body">
      <asp:HiddenField ID="hfCategoryID" runat="server" />
      <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />
      <div class="form-row">
        <div class="form-group col-3">
          <label><i class="fa-solid fa-hashtag"></i> ID</label>
          <asp:TextBox ID="txtCategoryID" runat="server" CssClass="form-control" ReadOnly="true" placeholder="Auto" />
        </div>
        <div class="form-group col-6">
          <label><i class="fa-solid fa-tag"></i> Category Name <span class="text-danger">*</span></label>
          <asp:TextBox ID="txtCategoryName" runat="server" CssClass="form-control" placeholder="Enter category name" />
          <asp:RequiredFieldValidator ID="rfvCategoryName" runat="server" ControlToValidate="txtCategoryName"
            ErrorMessage="Category name is required" CssClass="text-danger" Display="Dynamic" />
        </div>
        <div class="form-group col-3">
          <label><i class="fa-solid fa-check-circle"></i> Active <span class="text-danger">*</span></label>
          <asp:DropDownList ID="ddlActive" runat="server" CssClass="form-control">
            <asp:ListItem Value="1">Yes</asp:ListItem>
            <asp:ListItem Value="0">No</asp:ListItem>
          </asp:DropDownList>
        </div>
      </div>
      <div class="form-row">
        <div class="form-group col-12">
          <label><i class="fa-solid fa-align-left"></i> Description</label>
          <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" placeholder="Enter description" />
        </div>
      </div>
    </div>
  </asp:Panel>

  <!-- Grid Card -->
  <div class="card">
    <div class="card-header">
      <h3 class="card-title"><i class="fas fa-table"></i> Categories List</h3>
    </div>
    <div class="card-body">
      <div class="grid-container">
        <asp:GridView ID="gvCategories" runat="server" CssClass="data-table" AutoGenerateColumns="false"
          OnRowCommand="gvCategories_RowCommand">
          <Columns>
            <asp:BoundField DataField="CategoryID" HeaderText="ID" ItemStyle-Width="60px" />
            <asp:BoundField DataField="CategoryName" HeaderText="Category Name" />
            <asp:BoundField DataField="Description" HeaderText="Description" />
            <asp:TemplateField HeaderText="Status" ItemStyle-Width="100px">
              <ItemTemplate>
                <span class="status-badge <%# Convert.ToBoolean(Eval("Active")) ? "status-active" : "status-inactive" %>">
                  <%# Convert.ToBoolean(Eval("Active")) ? "Active" : "Inactive" %>
                </span>
              </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Actions" ItemStyle-Width="120px">
              <ItemTemplate>
                <div class="action-buttons">
                  <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditCategory" CommandArgument='<%# Eval("CategoryID") %>'
                    CssClass="btn btn-warning btn-icon" ToolTip="Edit">
                    <i class="fas fa-edit"></i>
                  </asp:LinkButton>
                  <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteCategory" CommandArgument='<%# Eval("CategoryID") %>'
                    CssClass="btn btn-danger btn-icon" ToolTip="Delete" OnClientClick="return confirm('Are you sure?');">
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

  <script>
    function showForm() {
      document.querySelector('.card').style.display = 'block';
      window.scrollTo({ top: 0, behavior: 'smooth' });
    }
    function hideForm() {
      document.querySelector('.card').style.display = 'none';
    }
  </script>
</asp:Content>
