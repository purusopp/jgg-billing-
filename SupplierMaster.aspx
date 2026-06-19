<%@ Page Title="Supplier Master" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SupplierMaster.aspx.cs" Inherits="LoanManagement.SupplierMaster" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
  <div class="page-header">
    <h1><i class="fas fa-truck"></i> Supplier Master</h1>
    <asp:Button ID="btnAddNew" runat="server" Text="Add New Supplier" CssClass="btn btn-primary" OnClick="btnAddNew_Click" />
  </div>

  <asp:Panel ID="pnlForm" runat="server" CssClass="form-panel" Visible="false">
    <div class="card">
      <div class="card-header">
        <h3><asp:Label ID="lblFormTitle" runat="server" Text="Add New Supplier"></asp:Label></h3>
      </div>
      <div class="card-body">
        <div class="row">
          <div class="col-md-6">
            <div class="form-group">
              <label>Supplier Name <span class="required">*</span></label>
              <asp:TextBox ID="txtSupplierName" runat="server" CssClass="form-control"></asp:TextBox>
              <asp:RequiredFieldValidator ID="rfvSupplierName" runat="server" ControlToValidate="txtSupplierName" ErrorMessage="Supplier name is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
          </div>
          <div class="col-md-6">
            <div class="form-group">
              <label>Phone Number <span class="required">*</span></label>
              <asp:TextBox ID="txtPhoneNumber" runat="server" CssClass="form-control" MaxLength="15"></asp:TextBox>
              <asp:RequiredFieldValidator ID="rfvPhoneNumber" runat="server" ControlToValidate="txtPhoneNumber" ErrorMessage="Phone number is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
              <asp:RegularExpressionValidator ID="revPhoneNumber" runat="server" ControlToValidate="txtPhoneNumber" ErrorMessage="Invalid phone format" ValidationExpression="^[0-9]{10,15}$" CssClass="text-danger" Display="Dynamic"></asp:RegularExpressionValidator>
            </div>
          </div>
        </div>

        <div class="row">
          <div class="col-md-12">
            <div class="form-group">
              <label>Address <span class="required">*</span></label>
              <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" MaxLength="500"></asp:TextBox>
              <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtAddress" ErrorMessage="Address is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
              <small class="form-text text-muted"><span id="addressCount">0</span>/500 characters</small>
            </div>
          </div>
        </div>

        <div class="row">
          <div class="col-md-6">
            <div class="form-group">
              <label>Pin Code <span class="required">*</span></label>
              <asp:TextBox ID="txtPinCode" runat="server" CssClass="form-control" MaxLength="6"></asp:TextBox>
              <asp:RequiredFieldValidator ID="rfvPinCode" runat="server" ControlToValidate="txtPinCode" ErrorMessage="Pin code is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
              <asp:RegularExpressionValidator ID="revPinCode" runat="server" ControlToValidate="txtPinCode" ErrorMessage="Invalid pin code format" ValidationExpression="^[0-9]{6}$" CssClass="text-danger" Display="Dynamic"></asp:RegularExpressionValidator>
            </div>
          </div>
          <div class="col-md-6">
            <div class="form-group">
              <label>Active</label>
              <asp:DropDownList ID="ddlActive" runat="server" CssClass="form-control">
                <asp:ListItem Value="Yes" Selected="True">Yes</asp:ListItem>
                <asp:ListItem Value="No">No</asp:ListItem>
              </asp:DropDownList>
            </div>
          </div>
        </div>

        <div class="form-actions">
          <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-success" OnClick="btnSave_Click" />
          <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary" OnClick="btnCancel_Click" CausesValidation="false" />
        </div>
      </div>
    </div>
  </asp:Panel>

  <div class="card mt-4">
    <div class="card-header">
      <h3>Suppliers</h3>
    </div>
    <div class="card-body">
      <asp:GridView ID="gvSuppliers" runat="server" CssClass="data-table" AutoGenerateColumns="false" OnRowCommand="gvSuppliers_RowCommand">
        <Columns>
          <asp:BoundField DataField="SupplierID" HeaderText="ID" />
          <asp:BoundField DataField="SupplierName" HeaderText="Supplier Name" />
          <asp:BoundField DataField="PhoneNumber" HeaderText="Phone Number" />
          <asp:BoundField DataField="Address" HeaderText="Address" />
          <asp:BoundField DataField="PinCode" HeaderText="Pin Code" />
          <asp:BoundField DataField="Active" HeaderText="Active" />
          <asp:TemplateField HeaderText="Actions">
            <ItemTemplate>
              <asp:LinkButton ID="lnkView" runat="server" CommandName="ViewSupplier" CommandArgument='<%# Eval("SupplierID") %>' CssClass="btn btn-sm btn-info" ToolTip="View Details">
                <i class="fas fa-eye"></i>
              </asp:LinkButton>
              <asp:LinkButton ID="lnkEdit" runat="server" CommandName="EditSupplier" CommandArgument='<%# Eval("SupplierID") %>' CssClass="btn btn-sm btn-primary" ToolTip="Edit Supplier">
                <i class="fas fa-edit"></i>
              </asp:LinkButton>
              <asp:LinkButton ID="lnkDelete" runat="server" CommandName="DeleteSupplier" CommandArgument='<%# Eval("SupplierID") %>' CssClass="btn btn-sm btn-danger" ToolTip="Delete Supplier" OnClientClick="return confirm('Are you sure you want to delete this supplier?');">
                <i class="fas fa-trash"></i>
              </asp:LinkButton>
            </ItemTemplate>
          </asp:TemplateField>
        </Columns>
      </asp:GridView>
    </div>
  </div>

  <script type="text/javascript">
    (function () {
      var txtAddress = document.getElementById('<%= txtAddress.ClientID %>');
      var counterAddress = document.getElementById('addressCount');
      if (txtAddress && counterAddress) {
        var updateAddress = function () { counterAddress.innerText = (txtAddress.value || '').length; };
        txtAddress.addEventListener('input', updateAddress);
        updateAddress();
      }
    })();
  </script>
</asp:Content>
