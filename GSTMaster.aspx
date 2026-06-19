<%@ Page Title="GST Master" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="GSTMaster.aspx.cs" Inherits="LoanManagement.GSTMaster" %>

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
                    <i class="fas fa-percent"></i>
                    <div class="header-text">
                        <h2>Add New GST</h2>
                        <p>Configure GST rates and taxes</p>
                    </div>
                </div>
                <asp:Button ID="btnNew" runat="server" Text="+ New GST" 
                    CssClass="btn btn-primary" OnClick="btnNew_Click" CausesValidation="false" 
                    Style="position: absolute; right: 20px; top: 20px;" />
            </div>

            <div class="card-body">
                <div class="form-grid">
                    <!-- GST Number -->
                    <div class="form-group">
                        <label>
                            <i class="fas fa-receipt"></i> GST Number
                        </label>
                        <asp:TextBox ID="txtGSTNumber" runat="server" CssClass="form-control" 
                            placeholder="e.g., 5%, 12%, 18%"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvGSTNumber" runat="server" 
                            ControlToValidate="txtGSTNumber" ErrorMessage="GST Number is required" 
                            CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <!-- Description -->
                    <div class="form-group">
                        <label>
                            <i class="fas fa-align-left"></i> Description
                        </label>
                        <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" 
                            placeholder="GST description"></asp:TextBox>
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
                    <asp:Button ID="btnSave" runat="server" Text="Save GST" 
                        CssClass="btn btn-primary" OnClick="btnSave_Click" />
                    <asp:Button ID="btnUpdate" runat="server" Text="Update GST" 
                        CssClass="btn btn-warning" OnClick="btnUpdate_Click" Visible="false" />
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" 
                        CssClass="btn btn-secondary" OnClick="btnCancel_Click" CausesValidation="false" />
                </div>
            </div>
        </div>

        <!-- GST List Section -->
        <div class="list-card">
            <div class="card-header">
                <div class="header-content">
                    <i class="fas fa-list"></i>
                    <div class="header-text">
                        <h2>GST Master List</h2>
                        <p>Manage all GST rates</p>
                    </div>
                </div>
            </div>

            <div class="card-body">
                <asp:GridView ID="gvGST" runat="server" CssClass="data-table" 
                    AutoGenerateColumns="false" OnRowCommand="gvGST_RowCommand" 
                    DataKeyNames="GSTId" EmptyDataText="No GST records found">
                    <Columns>
                        <asp:BoundField DataField="GSTId" HeaderText="ID" 
                            HeaderStyle-CssClass="col-id" ItemStyle-CssClass="col-id" />
                        <asp:BoundField DataField="GSTNumber" HeaderText="GST Number" 
                            HeaderStyle-CssClass="col-name" ItemStyle-CssClass="col-name" />
                        <asp:BoundField DataField="Description" HeaderText="Description" 
                            HeaderStyle-CssClass="col-name" ItemStyle-CssClass="col-name" />
                        <asp:TemplateField HeaderText="Status" HeaderStyle-CssClass="col-status" ItemStyle-CssClass="col-status">
                            <ItemTemplate>
                                <%# Convert.ToBoolean(Eval("IsActive")) ? "Active" : "Inactive" %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="col-actions" ItemStyle-CssClass="col-actions">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditGST" 
                                    CommandArgument='<%# Eval("GSTId") %>' CssClass="btn-action btn-edit" 
                                    CausesValidation="false" Title="Edit">
                                    <i class="fas fa-edit"></i>
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteGST" 
                                    CommandArgument='<%# Eval("GSTId") %>' CssClass="btn-action btn-delete" 
                                    CausesValidation="false" Title="Delete"
                                    OnClientClick="return confirm('Are you sure you want to delete this GST?');">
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
