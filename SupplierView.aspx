<%@ Page Title="Supplier View" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SupplierView.aspx.cs" Inherits="LoanManagement.SupplierView" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
  <div class="page-header">
    <h1><i class="fas fa-truck"></i> Supplier Details</h1>
    <asp:HyperLink ID="lnkBack" runat="server" CssClass="btn btn-secondary" NavigateUrl="~/SupplierMaster.aspx">
      <i class="fas fa-arrow-left"></i> Back to List
    </asp:HyperLink>
  </div>

  <div class="card">
    <div class="card-body">
      <div class="row">
        <div class="col-md-6">
          <p><strong>Supplier ID:</strong> <asp:Label ID="lblSupplierID" runat="server"></asp:Label></p>
          <p><strong>Supplier Name:</strong> <asp:Label ID="lblSupplierName" runat="server"></asp:Label></p>
          <p><strong>Phone Number:</strong> <asp:Label ID="lblPhoneNumber" runat="server"></asp:Label></p>
        </div>
        <div class="col-md-6">
          <p><strong>Address:</strong> <asp:Label ID="lblAddress" runat="server"></asp:Label></p>
          <p><strong>Pin Code:</strong> <asp:Label ID="lblPinCode" runat="server"></asp:Label></p>
          <p><strong>Active:</strong> <asp:Label ID="lblActive" runat="server"></asp:Label></p>
        </div>
      </div>
    </div>
  </div>
</asp:Content>
