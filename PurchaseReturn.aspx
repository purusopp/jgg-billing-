<%@ Page Title="Purchase Return" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PurchaseReturn.aspx.cs" Inherits="LoanManagementSystem.PurchaseReturn" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid mt-4">
        <!-- Page Header -->
        <div class="row mb-4">
            <div class="col-12">
                <h1 class="page-title">
                    <i class="fas fa-undo"></i>
                    Purchase Return
                </h1>
            </div>
        </div>

        <!-- Form Section -->
        <div class="row mb-4">
            <div class="col-lg-10 col-md-12 mx-auto">
                <div class="card">
                    <div class="card-header bg-primary text-white">
                        <h5 class="mb-0">
                            <i class="fas fa-file-invoice"></i>
                            Return Details
                        </h5>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <!-- Return ID -->
                            <div class="col-md-3 mb-3">
                                <label class="form-label">Return ID</label>
                                <asp:TextBox ID="txtReturnID" runat="server" CssClass="form-control" ReadOnly="true" placeholder="Auto-generated"></asp:TextBox>
                            </div>

                            <!-- Return Date -->
                            <div class="col-md-3 mb-3">
                                <label class="form-label">Return Date <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtReturnDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvReturnDate" runat="server" ControlToValidate="txtReturnDate"
                                    ErrorMessage="Return Date is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>

                            <!-- Purchase No -->
                            <div class="col-md-3 mb-3">
                                <label class="form-label">Purchase No <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtPurchaseNo" runat="server" CssClass="form-control" placeholder="Enter Purchase Number"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvPurchaseNo" runat="server" ControlToValidate="txtPurchaseNo"
                                    ErrorMessage="Purchase No is required" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>

                            <!-- Search Button -->
                            <div class="col-md-3 mb-3 d-flex align-items-end">
                                <asp:Button ID="btnSearchPurchase" runat="server" CssClass="btn btn-success w-100"
                                    Text="Search Purchase" OnClick="btnSearchPurchase_Click" />
                            </div>
                        </div>

                        <!-- Purchase Date (Read-only) -->
                        <div class="row">
                            <div class="col-md-3 mb-3">
                                <label class="form-label">Purchase Date</label>
                                <asp:TextBox ID="txtPurchaseDate" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                            </div>

                            <!-- Supplier Name (Read-only) -->
                            <div class="col-md-3 mb-3">
                                <label class="form-label">Supplier Name</label>
                                <asp:TextBox ID="txtSupplierName" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                            </div>

                            <!-- Supplier ID (Hidden) -->
                            <asp:HiddenField ID="hfSupplierID" runat="server" />
                            <asp:HiddenField ID="hfPurchaseID" runat="server" />
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Messages -->
        <div class="row mb-4">
            <div class="col-lg-10 col-md-12 mx-auto">
                <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-dismissible fade show" role="alert">
                    <asp:Literal ID="litMessage" runat="server"></asp:Literal>
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </asp:Panel>
            </div>
        </div>

        <!-- Items Grid Section -->
        <div class="row mb-4">
            <div class="col-lg-10 col-md-12 mx-auto">
                <div class="card">
                    <div class="card-header bg-info text-white">
                        <h5 class="mb-0">
                            <i class="fas fa-list"></i>
                            Return Items
                        </h5>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <asp:GridView ID="gvReturnItems" runat="server" CssClass="table table-hover table-striped"
                                AutoGenerateColumns="false" EmptyDataText="No items found. Please search a purchase first."
                                OnRowCommand="gvReturnItems_RowCommand">
                                <Columns>
                                    <asp:BoundField DataField="ItemID" HeaderText="Item ID" Visible="false" />
                                    <asp:BoundField DataField="ItemName" HeaderText="Item Name" ItemStyle-Width="25%" />
                                    <asp:BoundField DataField="PurchaseQty" HeaderText="Purchased Qty" ItemStyle-Width="15%" />
                                    <asp:BoundField DataField="Rate" HeaderText="Rate" DataFormatString="{0:C}" ItemStyle-Width="15%" />
                                    
                                    <asp:TemplateField HeaderText="Return Qty" ItemStyle-Width="15%">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtReturnQty" runat="server" CssClass="form-control form-control-sm"
                                                TextMode="Number" Text="0" min="0" Max='<%# Eval("PurchaseQty") %>'></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Total Amount" ItemStyle-Width="20%">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtTotalAmount" runat="server" CssClass="form-control form-control-sm" ReadOnly="true"></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <HeaderStyle CssClass="table-dark text-white" />
                                <RowStyle CssClass="align-middle" />
                            </asp:GridView>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Summary Section -->
        <div class="row mb-4">
            <div class="col-lg-10 col-md-12 mx-auto">
                <div class="row">
                    <div class="col-md-3">
                        <div class="card text-center border-primary">
                            <div class="card-body">
                                <h6 class="card-title">Total Return Amount</h6>
                                <h4 class="text-primary">
                                    <asp:Literal ID="litTotalReturnAmount" runat="server" Text="₹ 0.00"></asp:Literal>
                                </h4>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card text-center border-info">
                            <div class="card-body">
                                <h6 class="card-title">Total Items</h6>
                                <h4 class="text-info">
                                    <asp:Literal ID="litTotalItems" runat="server" Text="0"></asp:Literal>
                                </h4>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Action Buttons -->
        <div class="row mb-4">
            <div class="col-lg-10 col-md-12 mx-auto">
                <div class="d-flex gap-2 justify-content-end">
                    <asp:Button ID="btnSaveReturn" runat="server" CssClass="btn btn-success btn-lg"
                        Text="Save Return" OnClick="btnSaveReturn_Click" />
                    <asp:Button ID="btnClear" runat="server" CssClass="btn btn-secondary btn-lg"
                        Text="Clear" OnClick="btnClear_Click" />
                </div>
            </div>
        </div>
    </div>

    <style>
        .page-title {
            color: #2c3e50;
            font-weight: 600;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 3px solid #007bff;
        }

        .card {
            border: none;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
        }

        .card-header {
            border-radius: 8px 8px 0 0 !important;
        }

        .table-hover tbody tr:hover {
            background-color: #f8f9fa;
        }

        .form-control:read-only {
            background-color: #e9ecef;
        }

        .text-danger {
            color: #dc3545 !important;
        }

        @media (max-width: 768px) {
            .table-responsive {
                font-size: 0.9rem;
            }

            .btn-lg {
                padding: 0.4rem 0.8rem;
                font-size: 0.9rem;
            }
        }
    </style>

    <script>
        // Calculate total amount when return qty changes
        function calculateTotal(row) {
            const returnQtyInput = row.querySelector('[id*="txtReturnQty"]');
            const totalAmountInput = row.querySelector('[id*="txtTotalAmount"]');

            if (returnQtyInput && totalAmountInput) {
                const returnQty = parseFloat(returnQtyInput.value) || 0;
                const rate = parseFloat(row.cells[3].innerText.replace('₹', '').trim()) || 0;
                const total = returnQty * rate;

                totalAmountInput.value = total.toFixed(2);
                updateSummary();
            }
        }

        function updateSummary() {
            const rows = document.querySelectorAll('#gvReturnItems tbody tr');
            let totalAmount = 0;
            let totalItems = 0;

            rows.forEach(row => {
                const returnQtyInput = row.querySelector('[id*="txtReturnQty"]');
                const totalAmountInput = row.querySelector('[id*="txtTotalAmount"]');

                if (returnQtyInput && totalAmountInput) {
                    const returnQty = parseFloat(returnQtyInput.value) || 0;
                    const totalAmount_row = parseFloat(totalAmountInput.value) || 0;

                    if (returnQty > 0) {
                        totalItems += returnQty;
                        totalAmount += totalAmount_row;
                    }
                }
            });

            document.querySelector('[id*="litTotalReturnAmount"]').innerText = '₹ ' + totalAmount.toFixed(2);
            document.querySelector('[id*="litTotalItems"]').innerText = totalItems.toFixed(0);
        }

        // Attach event listeners to all return qty inputs
        document.addEventListener('DOMContentLoaded', function () {
            document.querySelectorAll('[id*="txtReturnQty"]').forEach(input => {
                input.addEventListener('change', function () {
                    calculateTotal(this.closest('tr'));
                });
                input.addEventListener('input', function () {
                    calculateTotal(this.closest('tr'));
                });
            });
        });
    </script>
</asp:Content>
