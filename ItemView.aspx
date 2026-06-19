<%@ Page Title="Item View" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ItemView.aspx.cs" Inherits="LoanManagement.ItemView" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
  <link rel="stylesheet" href="~/Content/ItemMaster.css" />

  <div class="page-header">
    <h1><i class="fas fa-box"></i> Item Details</h1>
    <asp:HyperLink ID="lnkBack" runat="server" CssClass="btn btn-secondary" NavigateUrl="~/ItemMaster.aspx">
      <i class="fas fa-arrow-left"></i> Back to List
    </asp:HyperLink>
  </div>

  <div class="card">
    <div class="card-header">
      <h3><asp:Label ID="lblItemName" runat="server"></asp:Label></h3>
    </div>
    <div class="card-body">
      <div class="row">
        <div class="col-md-6">
          <p><strong>Item ID:</strong> <asp:Label ID="lblItemID" runat="server"></asp:Label></p>
          <p><strong>Item Name:</strong> <asp:Label ID="lblItemNameDetails" runat="server"></asp:Label></p>
          <p><strong>Category:</strong> <asp:Label ID="lblCategory" runat="server"></asp:Label></p>
          <p><strong>Date:</strong> <asp:Label ID="lblDate" runat="server"></asp:Label></p>
        </div>
        <div class="col-md-6">
          <p><strong>UOM:</strong> <asp:Label ID="lblUOM" runat="server"></asp:Label></p>
          <p><strong>Price:</strong> <asp:Label ID="lblPrice" runat="server"></asp:Label></p>
          <p><strong>Bar Code:</strong> <asp:Label ID="lblBarCode" runat="server"></asp:Label></p>
          <p><strong>HSN Code:</strong> <asp:Label ID="lblHSNCode" runat="server"></asp:Label></p>
        </div>
      </div>

      <div class="row mt-4">
        <div class="col-md-12">
          <h5>Item Images</h5>
          <div class="image-gallery" id="imageGallery">
            <asp:Literal ID="litImages" runat="server"></asp:Literal>
          </div>
        </div>
      </div>

      <div class="row mt-4">
        <div class="col-md-12">
          <p><strong>Status:</strong> <asp:Label ID="lblActive" runat="server"></asp:Label></p>
        </div>
      </div>
    </div>
  </div>
</asp:Content>
