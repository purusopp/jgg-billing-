<%@ Page Title="Sales Return" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SalesReturn.aspx.cs" Inherits="Operations.SalesReturn" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        /* Sales Invoice Form Styling */

:root {
    --primary-color: #2563eb;
    --success-color: #10b981;
    --danger-color: #ef4444;
    --warning-color: #f59e0b;
    --info-color: #0ea5e9;
    --light-bg: #f8fafc;
    --border-color: #e2e8f0;
    --text-primary: #1e293b;
    --text-secondary: #64748b;
    --shadow-sm: 0 1px 2px 0 rgba(0, 0, 0, 0.05);
    --shadow-md: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
    --shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
}

.invoice-container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 20px;
    background-color: #ffffff;
    border-radius: 8px;
    box-shadow: var(--shadow-lg);
}

.invoice-header-section {
    background: linear-gradient(135deg, var(--primary-color) 0%, #1e40af 100%);
    color: white;
    padding: 30px;
    border-radius: 8px 8px 0 0;
    margin-bottom: 30px;
}

.invoice-title {
    font-size: 2.5rem;
    font-weight: 700;
    margin: 0 0 20px 0;
    text-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.invoice-header-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
    gap: 20px;
    margin-top: 20px;
}

.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    font-weight: 600;
    margin-bottom: 8px;
    color: var(--text-primary);
    font-size: 0.95rem;
}

.invoice-header-section .form-group label {
    color: white;
}

.form-control {
    width: 100%;
    padding: 12px 15px;
    border: 2px solid var(--border-color);
    border-radius: 6px;
    font-size: 0.95rem;
    transition: all 0.3s ease;
    font-family: inherit;
}

.form-control:focus {
    outline: none;
    border-color: var(--primary-color);
    box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
    background-color: #f0f9ff;
}

.invoice-header-section .form-control {
    background-color: rgba(255, 255, 255, 0.95);
}

/* Section Styling */
.customer-details-section,
.items-selection-section,
.invoice-items-section,
.payment-section {
    margin-bottom: 30px;
    padding: 25px;
    background-color: var(--light-bg);
    border-left: 4px solid var(--primary-color);
    border-radius: 6px;
}

.section-title {
    font-size: 1.5rem;
    font-weight: 700;
    color: var(--text-primary);
    margin-bottom: 20px;
    display: flex;
    align-items: center;
}

.section-title::before {
    content: '';
    display: inline-block;
    width: 4px;
    height: 24px;
    background-color: var(--primary-color);
    border-radius: 2px;
    margin-right: 12px;
}

.customer-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 20px;
}

/* Selection Methods */
.selection-methods {
    margin-bottom: 30px;
}

.method-group {
    margin-bottom: 25px;
    padding: 20px;
    background-color: white;
    border: 2px solid var(--border-color);
    border-radius: 6px;
    transition: all 0.3s ease;
}

.method-group:hover {
    border-color: var(--primary-color);
    box-shadow: var(--shadow-md);
}

.method-label {
    display: flex;
    align-items: center;
    cursor: pointer;
    font-weight: 600;
    color: var(--text-primary);
    margin-bottom: 15px;
}

.method-label input[type="radio"] {
    margin-right: 12px;
    width: 18px;
    height: 18px;
    cursor: pointer;
    accent-color: var(--primary-color);
}

.selection-panel {
    padding: 15px 0 0 30px;
    animation: slideDown 0.3s ease;
}

@keyframes slideDown {
    from {
        opacity: 0;
        transform: translateY(-10px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.checkbox-list {
    display: flex;
    flex-wrap: wrap;
    gap: 15px;
}

.checkbox-list input[type="checkbox"] {
    margin-right: 8px;
    width: 18px;
    height: 18px;
    cursor: pointer;
    accent-color: var(--primary-color);
}

.listbox {
    min-height: 150px;
    padding: 10px;
    border: 2px solid var(--border-color);
    border-radius: 6px;
}

/* Item Entry Form */
.item-entry-form {
    background-color: white;
    padding: 25px;
    border-radius: 6px;
    margin-top: 20px;
    box-shadow: var(--shadow-sm);
}

.item-entry-form h3 {
    font-size: 1.2rem;
    color: var(--text-primary);
    margin-bottom: 20px;
}

.item-form-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
    gap: 15px;
    margin-bottom: 20px;
}

.full-width {
    grid-column: 1 / -1;
}

/* Invoice Items Grid */
.items-grid {
    width: 100%;
    border-collapse: collapse;
    margin-top: 15px;
}

.items-grid th {
    background-color: var(--primary-color);
    color: white;
    padding: 15px;
    text-align: left;
    font-weight: 600;
    font-size: 0.9rem;
}

.items-grid td {
    padding: 12px 15px;
    border-bottom: 1px solid var(--border-color);
}

.items-grid tr:hover {
    background-color: var(--light-bg);
    transition: background-color 0.2s ease;
}

.btn-action {
    padding: 6px 12px;
    border: none;
    border-radius: 4px;
    font-size: 0.85rem;
    cursor: pointer;
    transition: all 0.3s ease;
    text-decoration: none;
    display: inline-block;
    margin-right: 5px;
}

.btn-action.edit {
    background-color: var(--info-color);
    color: white;
}

.btn-action.edit:hover {
    background-color: #0284c7;
    transform: translateY(-2px);
    box-shadow: var(--shadow-md);
}

.btn-action.delete {
    background-color: var(--danger-color);
    color: white;
}

.btn-action.delete:hover {
    background-color: #dc2626;
    transform: translateY(-2px);
    box-shadow: var(--shadow-md);
}

/* Invoice Summary */
.invoice-summary-section {
    background: white;
    padding: 25px;
    border-radius: 6px;
    margin-bottom: 30px;
    box-shadow: var(--shadow-md);
}

.summary-container {
    display: flex;
    flex-direction: column;
    gap: 12px;
}

.summary-row {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 12px 15px;
    background-color: var(--light-bg);
    border-radius: 4px;
    font-size: 1.1rem;
}

.summary-row.highlight {
    background: linear-gradient(135deg, var(--primary-color) 0%, #1e40af 100%);
    color: white;
    font-weight: 700;
    font-size: 1.2rem;
    padding: 15px;
}

.summary-label {
    font-weight: 600;
    color: var(--text-primary);
}

.summary-row.highlight .summary-label {
    color: white;
}

.summary-value {
    font-weight: 600;
    color: var(--primary-color);
}

.summary-row.highlight .summary-value {
    color: white;
}

/* Payment Section */
.payment-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 20px;
}

.payment-options {
    display: flex;
    flex-direction: column;
    gap: 12px;
}

.payment-option {
    display: flex;
    align-items: center;
    padding: 12px 15px;
    background-color: white;
    border: 2px solid var(--border-color);
    border-radius: 6px;
    cursor: pointer;
    transition: all 0.3s ease;
}

.payment-option:hover {
    border-color: var(--primary-color);
    background-color: #f0f9ff;
}

.payment-option input[type="radio"] {
    margin-right: 12px;
    width: 18px;
    height: 18px;
    cursor: pointer;
    accent-color: var(--primary-color);
}

.payment-option input[type="radio"]:checked + label {
    color: var(--primary-color);
}

/* Action Buttons */
.action-buttons {
    display: flex;
    gap: 15px;
    flex-wrap: wrap;
    justify-content: center;
    padding: 30px 0;
}

.btn {
    padding: 12px 30px;
    border: none;
    border-radius: 6px;
    font-size: 1rem;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    text-decoration: none;
    display: inline-block;
}

.btn-primary {
    background-color: var(--primary-color);
    color: white;
}

.btn-primary:hover {
    background-color: #1d4ed8;
    transform: translateY(-2px);
    box-shadow: var(--shadow-lg);
}

.btn-success {
    background-color: var(--success-color);
    color: white;
}

.btn-success:hover {
    background-color: #059669;
    transform: translateY(-2px);
    box-shadow: var(--shadow-lg);
}

.btn-secondary {
    background-color: var(--text-secondary);
    color: white;
}

.btn-secondary:hover {
    background-color: #475569;
    transform: translateY(-2px);
    box-shadow: var(--shadow-lg);
}

.btn-info {
    background-color: var(--info-color);
    color: white;
}

.btn-info:hover {
    background-color: #0284c7;
    transform: translateY(-2px);
    box-shadow: var(--shadow-lg);
}

.btn:active {
    transform: translateY(0);
}

/* Messages */
.message-label {
    display: block;
    padding: 15px 20px;
    margin-top: 20px;
    border-radius: 6px;
    font-weight: 600;
    animation: slideIn 0.3s ease;
}

@keyframes slideIn {
    from {
        opacity: 0;
        transform: translateY(-10px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.message-error {
    background-color: #fee2e2;
    color: #991b1b;
    border-left: 4px solid var(--danger-color);
}

.message-success {
    background-color: #dcfce7;
    color: #166534;
    border-left: 4px solid var(--success-color);
}

.message-info {
    background-color: #cffafe;
    color: #164e63;
    border-left: 4px solid var(--info-color);
}

.validation-summary {
    background-color: #fef2f2;
    border: 2px solid var(--danger-color);
    border-radius: 6px;
    padding: 15px 20px;
    margin-top: 20px;
    color: #991b1b;
}

.validation-summary ul {
    margin: 0;
    padding-left: 20px;
}

.validation-summary li {
    margin-bottom: 8px;
}

/* Responsive Design */
@media (max-width: 768px) {
    .invoice-container {
        padding: 15px;
    }

    .invoice-header-section {
        padding: 20px;
    }

    .invoice-title {
        font-size: 1.8rem;
    }

    .invoice-header-grid {
        grid-template-columns: 1fr;
    }

    .item-form-grid {
        grid-template-columns: 1fr;
    }

    .items-grid {
        font-size: 0.85rem;
    }

    .items-grid td, .items-grid th {
        padding: 10px 8px;
    }

    .action-buttons {
        flex-direction: column;
    }

    .btn {
        width: 100%;
    }
}

/* Print Styles */
@media print {
    .print-actions,
    .action-buttons,
    .message-label,
    .validation-summary {
        display: none;
    }

    .invoice-container {
        box-shadow: none;
        padding: 0;
    }
}

    </style>
    <link rel="stylesheet" href="~/Styles/Sales.css" />
    <div class="sales-container">
        <div class="sales-header">
            <h1>Sales Return Form</h1>
            <p>Process customer returns and adjust inventory</p>
        </div>

        <div class="form-section">
            <h2>Return Header Information</h2>
            
            <div class="form-row">
                <div class="form-group">
                    <label for="txtSalesReturnID">Sales Return ID:</label>
                    <asp:TextBox ID="txtSalesReturnID" runat="server" ReadOnly="true" CssClass="form-control" Enabled="false"></asp:TextBox>
                    <small>Auto-generated</small>
                </div>

                <div class="form-group">
                    <label for="txtDate">Return Date:</label>
                    <asp:TextBox ID="txtDate" runat="server" TextMode="Date" CssClass="form-control" required="required"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label for="txtTime">Return Time:</label>
                    <asp:TextBox ID="txtTime" runat="server" TextMode="Time" CssClass="form-control" required="required"></asp:TextBox>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="ddlInvoiceNumber">Original Invoice Number:</label>
                    <asp:DropDownList ID="ddlInvoiceNumber" runat="server" CssClass="form-control" required="required" 
                        AutoPostBack="true" OnSelectedIndexChanged="InvoiceNumberChanged">
                        <asp:ListItem Value="">-- Select Invoice --</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="form-group">
                    <label for="txtInvoiceDate">Invoice Date:</label>
                    <asp:TextBox ID="txtInvoiceDate" runat="server" TextMode="Date" CssClass="form-control" ReadOnly="true" Enabled="false"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label for="txtCustomerName">Customer Name:</label>
                    <asp:TextBox ID="txtCustomerName" runat="server" CssClass="form-control" ReadOnly="true" Enabled="false"></asp:TextBox>
                </div>
            </div>
        </div>

        <!-- Return Items Grid Section -->
        <div class="form-section">
            <h2>Return Items</h2>
            
            <asp:GridView ID="gvReturnItems" runat="server" CssClass="data-table" AutoGenerateColumns="false" 
                OnRowDataBound="gvReturnItems_RowDataBound" OnRowCommand="gvReturnItems_RowCommand">
                <HeaderStyle CssClass="table-header" />
                <RowStyle CssClass="table-row" />
                <AlternatingRowStyle CssClass="table-row-alt" />
                <Columns>
                    <asp:BoundField DataField="SNo" HeaderText="S.No" />
                    <asp:BoundField DataField="ItemID" HeaderText="Item ID" />
                    <asp:BoundField DataField="ItemName" HeaderText="Item Name" />
                    <asp:BoundField DataField="SalesQty" HeaderText="Sales Qty" />
                    
                    <asp:TemplateField HeaderText="Return Qty">
                        <ItemTemplate>
                            <asp:TextBox ID="txtReturnQty" runat="server" TextMode="Number" 
                                Text='<%# Eval("ReturnQty") %>' CssClass="qty-input" 
                                onchange="calculateRowTotal(this)"></asp:TextBox>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="UOM" HeaderText="UOM" />
                    <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="{0:N2}" />
                    
                    <asp:TemplateField HeaderText="Discount (%)">
                        <ItemTemplate>
                            <asp:TextBox ID="txtDiscount" runat="server" TextMode="Number" 
                                Text='<%# Eval("DiscountPercent", "{0:N2}") %>' CssClass="discount-input" 
                                onchange="calculateRowTotal(this)"></asp:TextBox>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Total Amount">
                        <ItemTemplate>
                            <asp:Label ID="lblTotalAmount" runat="server" Text='<%# Eval("TotalAmount", "{0:N2}") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:CommandField ShowDeleteButton="true" DeleteText="Remove" ButtonType="Link" />
                </Columns>
                <EmptyDataTemplate>
                    <div style="padding: 20px; text-align: center; color: #7f8c8d;">
                        Select an invoice to view items available for return.
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>

        <!-- Summary Section -->
        <div class="form-section">
            <h2>Return Summary</h2>
            
            <div class="summary-cards">
                <div class="summary-card">
                    <label>Subtotal:</label>
                    <asp:Label ID="lblSubtotal" runat="server" Text="0.00" CssClass="summary-value"></asp:Label>
                </div>

                <div class="summary-card">
                    <label>Total Discount:</label>
                    <asp:Label ID="lblTotalDiscount" runat="server" Text="0.00" CssClass="summary-value"></asp:Label>
                </div>

                <div class="summary-card">
                    <label>GST (18%):</label>
                    <asp:Label ID="lblTotalGST" runat="server" Text="0.00" CssClass="summary-value"></asp:Label>
                </div>

                <div class="summary-card highlight">
                    <label>Grand Total:</label>
                    <asp:Label ID="lblGrandTotal" runat="server" Text="0.00" CssClass="summary-value"></asp:Label>
                </div>
            </div>

            <div class="amount-words">
                <label>Amount in Words:</label>
                <div class="amount-text">
                    <asp:Label ID="lblAmountInWords" runat="server" Text="Zero Rupees Only"></asp:Label>
                </div>
            </div>
        </div>

        <!-- Form Actions -->
        <div class="form-section">
            <h2>Actions</h2>
            <div class="button-group">
                <asp:Button ID="btnSaveReturn" runat="server" Text="Save Return" CssClass="btn btn-primary" 
                    OnClick="btnSaveReturn_Click" />
                <asp:Button ID="btnPrint" runat="server" Text="Print Return Note" CssClass="btn btn-secondary" 
                    OnClick="btnPrint_Click" />
                <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary" 
                    OnClick="btnClear_Click" />
            </div>
        </div>

        <!-- Status Messages -->
        <asp:Label ID="lblMessage" runat="server" CssClass="message-label"></asp:Label>
    </div>

    <script type="text/javascript">
        function calculateRowTotal(element) {
            var row = element.closest('tr');
            var returnQtyInput = row.querySelector('[id*="txtReturnQty"]');
            var discountInput = row.querySelector('[id*="txtDiscount"]');
            var totalLabel = row.querySelector('[id*="lblTotalAmount"]');
            var priceCell = row.cells[6].innerText.trim();

            var returnQty = parseFloat(returnQtyInput.value) || 0;
            var discount = parseFloat(discountInput.value) || 0;
            var price = parseFloat(priceCell) || 0;

            var subtotal = returnQty * price;
            var discountAmount = (subtotal * discount) / 100;
            var totalAmount = subtotal - discountAmount;

            totalLabel.innerText = totalAmount.toFixed(2);
            console.log('[v0] Row calculation - Qty: ' + returnQty + ', Price: ' + price + ', Discount: ' + discount + '%, Total: ' + totalAmount);

            calculateSummary();
        }

        function calculateSummary() {
            var allRows = document.querySelectorAll('#<%= gvReturnItems.ClientID %> tbody tr');
            var subtotal = 0;
            var totalDiscount = 0;
            var grandTotal = 0;

            allRows.forEach(function(row) {
                var totalCell = row.querySelector('[id*="lblTotalAmount"]');
                if (totalCell) {
                    var amount = parseFloat(totalCell.innerText) || 0;
                    subtotal += amount;
                }
            });

            var gst = (subtotal * 18) / 100;
            grandTotal = subtotal + gst;

            document.getElementById('<%= lblSubtotal.ClientID %>').innerText = subtotal.toFixed(2);
            document.getElementById('<%= lblTotalGST.ClientID %>').innerText = gst.toFixed(2);
            document.getElementById('<%= lblGrandTotal.ClientID %>').innerText = grandTotal.toFixed(2);
            document.getElementById('<%= lblAmountInWords.ClientID %>').innerText = convertToWords(Math.round(grandTotal));
        }

        function convertToWords(num) {
            var ones = ['', 'One', 'Two', 'Three', 'Four', 'Five', 'Six', 'Seven', 'Eight', 'Nine'];
            var teens = ['Ten', 'Eleven', 'Twelve', 'Thirteen', 'Fourteen', 'Fifteen', 'Sixteen', 'Seventeen', 'Eighteen', 'Nineteen'];
            var tens = ['', '', 'Twenty', 'Thirty', 'Forty', 'Fifty', 'Sixty', 'Seventy', 'Eighty', 'Ninety'];
            var scales = ['', 'Thousand', 'Lakh', 'Crore'];

            if (num === 0) return 'Zero Rupees Only';

            function convertHundreds(n) {
                var result = '';
                if (Math.floor(n / 100) > 0) {
                    result += ones[Math.floor(n / 100)] + ' Hundred ';
                }
                var remainder = n % 100;
                if (remainder >= 10 && remainder < 20) {
                    result += teens[remainder - 10] + ' ';
                } else {
                    if (Math.floor(remainder / 10) > 0) {
                        result += tens[Math.floor(remainder / 10)] + ' ';
                    }
                    if (remainder % 10 > 0) {
                        result += ones[remainder % 10] + ' ';
                    }
                }
                return result;
            }

            var result = '';
            var scale = 0;
            while (num > 0 && scale < scales.length) {
                var divisor = scale === 0 ? 100 : scale === 1 ? 1000 : 100000;
                var part = num % divisor;
                if (part > 0) {
                    result = convertHundreds(part) + scales[scale] + ' ' + result;
                }
                num = Math.floor(num / divisor);
                scale++;
            }

            return result.trim() + ' Rupees Only';
        }

        window.addEventListener('load', function () {
            calculateSummary();
        });
    </script>
</asp:Content>
