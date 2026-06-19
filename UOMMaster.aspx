<%@ Page Title="UOM Master" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UOMMaster.aspx.cs" Inherits="LoanManagement.UOMMaster" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <link rel="stylesheet" href="~/Content/customer.css" />

    <div class="customer-container">
        <!-- Alert Messages -->
        <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert">
            <asp:Label ID="lblMessage" runat="server"></asp:Label>
            <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                <span aria-hidden="true">&times;</span>
            </button>
        </asp:Panel>

        <!-- Form Section -->
        <div class="form-card">
            <div class="card-header">
                <div class="header-content">
                    <i class="fas fa-cube"></i>
                    <div class="header-text">
                        <h2>Add New UOM</h2>
                        <p>Configure units of measurement</p>
                    </div>
                </div>
                <asp:Button ID="btnNew" runat="server" Text="+ New UOM" 
                    CssClass="btn btn-primary" OnClick="btnNew_Click" CausesValidation="false" 
                    Style="position: absolute; right: 20px; top: 20px;" />
            </div>

            <div class="card-body">
                <div class="form-grid">
                    <!-- UOM Name -->
                    <div class="form-group">
                        <label>
                            <i class="fas fa-ruler"></i> UOM Name
                        </label>
                        <asp:TextBox ID="txtUOMName" runat="server" CssClass="form-control" 
                            placeholder="e.g., Pieces, Kg, Liter, Meter"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvUOMName" runat="server" 
                            ControlToValidate="txtUOMName" ErrorMessage="UOM Name is required" 
                            CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <!-- IsActive -->
                    <div class="form-group">
                        <label>
                            <i class="fas fa-toggle-on"></i> Active Status
                        </label>
                        <asp:DropDownList ID="ddlIsActive" runat="server" CssClass="form-control">
                            <asp:ListItem Text="Yes" Value="1"></asp:ListItem>
                            <asp:ListItem Text="No" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="button-group">
                    <asp:Button ID="btnSave" runat="server" Text="Save UOM" 
                        CssClass="btn btn-primary" OnClick="btnSave_Click" />
                    <asp:Button ID="btnUpdate" runat="server" Text="Update UOM" 
                        CssClass="btn btn-warning" OnClick="btnUpdate_Click" Visible="false" />
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" 
                        CssClass="btn btn-secondary" OnClick="btnCancel_Click" CausesValidation="false" />
                </div>
            </div>
        </div>

        <!-- UOM List Section -->
        <div class="list-card">
            <div class="card-header">
                <div class="header-content">
                    <i class="fas fa-list"></i>
                    <div class="header-text">
                        <h2>UOM Master List</h2>
                        <p>Manage all units of measurement</p>
                    </div>
                </div>
            </div>

            <div class="card-body">
                <asp:GridView ID="gvUOM" runat="server" CssClass="data-table" 
                    AutoGenerateColumns="false" OnRowCommand="gvUOM_RowCommand" 
                    DataKeyNames="UOMId" EmptyDataText="No UOM records found">
                    <Columns>
                        <asp:BoundField DataField="UOMId" HeaderText="ID" 
                            HeaderStyle-CssClass="col-id" ItemStyle-CssClass="col-id" />
                        <asp:BoundField DataField="UOMName" HeaderText="UOM Name" 
                            HeaderStyle-CssClass="col-name" ItemStyle-CssClass="col-name" />
                        <asp:TemplateField HeaderText="Status" HeaderStyle-CssClass="col-status" ItemStyle-CssClass="col-status">
                            <ItemTemplate>
                                <%# Convert.ToBoolean(Eval("IsActive")) ? "Active" : "Inactive" %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="col-actions" ItemStyle-CssClass="col-actions">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditUOM" 
                                    CommandArgument='<%# Eval("UOMId") %>' CssClass="btn-action btn-edit" 
                                    CausesValidation="false" Title="Edit">
                                    <i class="fas fa-edit"></i>
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteUOM" 
                                    CommandArgument='<%# Eval("UOMId") %>' CssClass="btn-action btn-delete" 
                                    CausesValidation="false" Title="Delete"
                                    OnClientClick="return confirm('Are you sure you want to delete this UOM?');">
                                    <i class="fas fa-trash"></i>
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</asp:Content>
