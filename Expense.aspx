<%@ Page Title="Expense Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Expense.aspx.cs" Inherits="LoanManagementSystem.Expense" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800&family=Fira+Mono:wght@400;700&display=swap" rel="stylesheet" />

    <!-- ═══════════════════════════════════════════════
         HIDDEN FIELDS
    ═══════════════════════════════════════════════ -->
    <asp:HiddenField ID="hfExpenseId" runat="server" />
    <asp:HiddenField ID="hfTotalAmount" runat="server" Value="0" />
    <asp:HiddenField ID="hfOpeningBalanceId" runat="server" />
    <asp:HiddenField ID="hfIncomeId" runat="server" />

    <div class="exp-wrapper">

        <!-- ── PAGE HEADER ── -->
        <div class="exp-page-header">
            <div class="exp-header-left">
                <span class="exp-header-icon"><i class="fas fa-wallet"></i></span>
                <div>
                    <h2 class="exp-page-title">Expense &amp; Income Management</h2>
                    <p class="exp-page-sub">Track spending · Record income · Monitor balance · Stay in control</p>
                </div>
            </div>
            <div class="exp-header-right">
                <span class="exp-date-badge"><i class="fas fa-calendar-day"></i> <span id="todayDate"></span></span>
            </div>
        </div>

        <!-- ── BALANCE SUMMARY CARDS ── -->
        <div class="exp-summary-row">
            <div class="exp-sum-card exp-sum-opening">
                <div class="exp-sum-icon"><i class="fas fa-vault"></i></div>
                <div class="exp-sum-body">
                    <span class="exp-sum-label">Opening Balance</span>
                    <span class="exp-sum-value">
                        ₹ <asp:Label ID="lblSumOpening" runat="server" Text="0.00"></asp:Label>
                    </span>
                </div>
            </div>
            <div class="exp-sum-card exp-sum-income">
                <div class="exp-sum-icon"><i class="fas fa-arrow-trend-up"></i></div>
                <div class="exp-sum-body">
                    <span class="exp-sum-label">Total Income</span>
                    <span class="exp-sum-value exp-income-value">
                        ₹ <asp:Label ID="lblSumIncome" runat="server" Text="0.00"></asp:Label>
                    </span>
                </div>
            </div>
            <div class="exp-sum-card exp-sum-expense">
                <div class="exp-sum-icon"><i class="fas fa-arrow-trend-down"></i></div>
                <div class="exp-sum-body">
                    <span class="exp-sum-label">Total Expenses</span>
                    <span class="exp-sum-value exp-expense-value">
                        ₹ <asp:Label ID="lblSumExpenses" runat="server" Text="0.00"></asp:Label>
                    </span>
                </div>
            </div>
            <div class="exp-sum-card exp-sum-balance">
                <div class="exp-sum-icon"><i class="fas fa-scale-balanced"></i></div>
                <div class="exp-sum-body">
                    <span class="exp-sum-label">Net Balance</span>
                    <span class="exp-sum-value exp-net-value">
                        ₹ <asp:Label ID="lblSumBalance" runat="server" Text="0.00"></asp:Label>
                    </span>
                </div>
            </div>
        </div>

        <!-- ── GLOBAL MESSAGE ── -->
        <asp:Label ID="lblMessage" runat="server" CssClass="exp-alert" style="display:none;"></asp:Label>

        <!-- ── TAB NAV ── -->
        <div class="exp-tabs">
            <button class="exp-tab-btn active" onclick="switchTab('addExpense',this)" type="button">
                <i class="fas fa-minus-circle"></i> <span>Add Expense</span>
            </button>
            <button class="exp-tab-btn" onclick="switchTab('addIncome',this)" type="button">
                <i class="fas fa-plus-circle"></i> <span>Add Income</span>
            </button>
            <button class="exp-tab-btn" onclick="switchTab('openingBalance',this)" type="button">
                <i class="fas fa-vault"></i> <span>Opening Balance</span>
            </button>
            <button class="exp-tab-btn" onclick="switchTab('viewExpense',this)" type="button">
                <i class="fas fa-table-list"></i> <span>View Expenses</span>
            </button>
            <button class="exp-tab-btn" onclick="switchTab('viewIncome',this)" type="button">
                <i class="fas fa-receipt"></i> <span>View Income</span>
            </button>
        </div>

        <!-- ════════════════════════════════════════════
             TAB 1 — ADD EXPENSE
        ════════════════════════════════════════════ -->
        <div id="addExpense" class="exp-panel active">
            <div class="exp-panel-inner">
                <h5 class="exp-section-title"><i class="fas fa-receipt"></i> New Expense Entry</h5>

                <div class="exp-form-grid">
                    <!-- Date -->
                    <div class="exp-form-group">
                        <label class="exp-label"><i class="fas fa-calendar-days"></i> Date <span class="req">*</span></label>
                        <asp:TextBox ID="txtExpenseDate" runat="server" CssClass="exp-input" TextMode="Date"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvDate" runat="server" ControlToValidate="txtExpenseDate"
                            ErrorMessage="Date is required" CssClass="exp-error" ValidationGroup="ExpenseForm" Display="Dynamic" />
                    </div>

                    <!-- Category -->
                    <div class="exp-form-group">
                        <label class="exp-label"><i class="fas fa-tags"></i> Category <span class="req">*</span></label>
                        <asp:DropDownList ID="ddlExpenseCategory" runat="server" CssClass="exp-input exp-select">
                            <asp:ListItem Value="">-- Select Category --</asp:ListItem>
                            <asp:ListItem Value="Tea">🍵 Tea</asp:ListItem>
                            <asp:ListItem Value="Salary">💼 Salary</asp:ListItem>
                            <asp:ListItem Value="Rent">🏠 Rent</asp:ListItem>
                            <asp:ListItem Value="Utilities">💡 Utilities</asp:ListItem>
                            <asp:ListItem Value="Transport">🚗 Transport</asp:ListItem>
                            <asp:ListItem Value="Supplies">📦 Supplies</asp:ListItem>
                            <asp:ListItem Value="Maintenance">🔧 Maintenance</asp:ListItem>
                            <asp:ListItem Value="Other">📋 Other</asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvCategory" runat="server" ControlToValidate="ddlExpenseCategory"
                            ErrorMessage="Category is required" CssClass="exp-error" ValidationGroup="ExpenseForm" Display="Dynamic" />
                    </div>

                    <!-- Item Name — full width -->
                    <div class="exp-form-group exp-full-width">
                        <label class="exp-label"><i class="fas fa-box-open"></i> Item Name / Description <span class="req">*</span></label>
                        <asp:TextBox ID="txtItemName" runat="server" CssClass="exp-input exp-textarea"
                            placeholder="Enter item or expense description" TextMode="MultiLine" Rows="2"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvItemName" runat="server" ControlToValidate="txtItemName"
                            ErrorMessage="Item name is required" CssClass="exp-error" ValidationGroup="ExpenseForm" Display="Dynamic" />
                    </div>

                    <!-- Qty -->
                    <div class="exp-form-group">
                        <label class="exp-label"><i class="fas fa-layer-group"></i> Quantity <span class="req">*</span></label>
                        <asp:TextBox ID="txtQty" runat="server" CssClass="exp-input" placeholder="0"
                            TextMode="Number" step="0.01" onkeyup="calculateTotal()" oninput="calculateTotal()"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvQty" runat="server" ControlToValidate="txtQty"
                            ErrorMessage="Quantity is required" CssClass="exp-error" ValidationGroup="ExpenseForm" Display="Dynamic" />
                    </div>

                    <!-- Unit Price -->
                    <div class="exp-form-group">
                        <label class="exp-label"><i class="fas fa-indian-rupee-sign"></i> Unit Price <span class="req">*</span></label>
                        <asp:TextBox ID="txtUnitPrice" runat="server" CssClass="exp-input" placeholder="0.00"
                            TextMode="Number" step="0.01" onkeyup="calculateTotal()" oninput="calculateTotal()"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvUnitPrice" runat="server" ControlToValidate="txtUnitPrice"
                            ErrorMessage="Unit price is required" CssClass="exp-error" ValidationGroup="ExpenseForm" Display="Dynamic" />
                    </div>

                    <!-- Total Amount (calculated) -->
                    <div class="exp-form-group">
                        <label class="exp-label"><i class="fas fa-calculator"></i> Total Amount</label>
                        <div class="exp-total-display exp-total-expense">
                            <asp:Label ID="lblTotalAmount" runat="server" Text="₹ 0.00"></asp:Label>
                        </div>
                    </div>

                    <!-- Remarks — full width -->
                    <div class="exp-form-group exp-full-width">
                        <label class="exp-label"><i class="fas fa-pen-to-square"></i> Remarks <span class="exp-optional">(optional)</span></label>
                        <asp:TextBox ID="txtRemarks" runat="server" CssClass="exp-input exp-textarea"
                            placeholder="Additional notes..." TextMode="MultiLine" Rows="2"></asp:TextBox>
                    </div>
                </div>

                <!-- Buttons -->
                <div class="exp-btn-row">
                    <asp:Button ID="btnAddExpense" runat="server" CssClass="exp-btn exp-btn-danger"
                        Text="➕ Add Expense" OnClick="btnAddExpense_Click" ValidationGroup="ExpenseForm" />
                    <asp:Button ID="btnResetExpense" runat="server" CssClass="exp-btn exp-btn-secondary"
                        Text="Reset" OnClick="btnResetExpense_Click" CausesValidation="False" />
                </div>
            </div>
        </div>

        <!-- ════════════════════════════════════════════
             TAB 2 — ADD INCOME  (NEW)
        ════════════════════════════════════════════ -->
        <div id="addIncome" class="exp-panel">
            <div class="exp-panel-inner">
                <h5 class="exp-section-title exp-income-title"><i class="fas fa-hand-holding-dollar"></i> New Income Entry</h5>
                <p class="exp-section-desc">Record all income sources here. Net Balance = Opening Balance + Total Income − Total Expenses.</p>

                <div class="exp-form-grid">
                    <!-- Income Date -->
                    <div class="exp-form-group">
                        <label class="exp-label"><i class="fas fa-calendar-days"></i> Date <span class="req">*</span></label>
                        <asp:TextBox ID="txtIncomeDate" runat="server" CssClass="exp-input" TextMode="Date"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvIncomeDate" runat="server" ControlToValidate="txtIncomeDate"
                            ErrorMessage="Date is required" CssClass="exp-error" ValidationGroup="IncomeForm" Display="Dynamic" />
                    </div>

                    <!-- Income Source / Category -->
                    <div class="exp-form-group">
                        <label class="exp-label"><i class="fas fa-tags"></i> Income Source <span class="req">*</span></label>
                        <asp:DropDownList ID="ddlIncomeSource" runat="server" CssClass="exp-input exp-select">
                            <asp:ListItem Value="">-- Select Source --</asp:ListItem>
                            <asp:ListItem Value="Salary">💼Bank</asp:ListItem>
                           
                            <asp:ListItem Value="Other">📋 Other</asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvIncomeSource" runat="server" ControlToValidate="ddlIncomeSource"
                            ErrorMessage="Source is required" CssClass="exp-error" ValidationGroup="IncomeForm" Display="Dynamic" />
                    </div>

                    <!-- Income Amount -->
                    <div class="exp-form-group">
                        <label class="exp-label"><i class="fas fa-indian-rupee-sign"></i> Income Amount <span class="req">*</span></label>
                        <asp:TextBox ID="txtIncomeAmount" runat="server" CssClass="exp-input" placeholder="0.00"
                            TextMode="Number" step="0.01" oninput="previewIncomeBalance()"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvIncomeAmount" runat="server" ControlToValidate="txtIncomeAmount"
                            ErrorMessage="Amount is required" CssClass="exp-error" ValidationGroup="IncomeForm" Display="Dynamic" />
                    </div>

                    <!-- Income Calc Display -->
                    <div class="exp-form-group">
                        <label class="exp-label"><i class="fas fa-calculator"></i> Amount Preview</label>
                        <div class="exp-total-display exp-total-income">
                            <asp:Label ID="lblIncomeAmountDisplay" runat="server" Text="₹ 0.00"></asp:Label>
                        </div>
                    </div>

                    <!-- Description — full width -->
                    <div class="exp-form-group exp-full-width">
                        <label class="exp-label"><i class="fas fa-file-lines"></i> Description <span class="req">*</span></label>
                        <asp:TextBox ID="txtIncomeDescription" runat="server" CssClass="exp-input exp-textarea"
                            placeholder="Describe the income source or transaction..." TextMode="MultiLine" Rows="2"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvIncomeDesc" runat="server" ControlToValidate="txtIncomeDescription"
                            ErrorMessage="Description is required" CssClass="exp-error" ValidationGroup="IncomeForm" Display="Dynamic" />
                    </div>

                    <!-- Remarks optional -->
                    <div class="exp-form-group exp-full-width">
                        <label class="exp-label"><i class="fas fa-pen-to-square"></i> Remarks <span class="exp-optional">(optional)</span></label>
                        <asp:TextBox ID="txtIncomeRemarks" runat="server" CssClass="exp-input"
                            placeholder="Additional notes..." TextMode="SingleLine"></asp:TextBox>
                    </div>
                </div>

                <!-- Live Balance Preview after income entry -->
                <div class="exp-balance-preview exp-income-preview" id="incomeBalancePreview" style="display:none;">
                    <div class="exp-preview-row">
                        <span><i class="fas fa-vault"></i> Opening Balance</span>
                        <span id="incPrevOpening">₹ 0.00</span>
                    </div>
                    <div class="exp-preview-row exp-preview-plus">
                        <span><i class="fas fa-plus-circle"></i> Total Income (+ this entry)</span>
                        <span id="incPrevIncome">₹ 0.00</span>
                    </div>
                    <div class="exp-preview-row exp-preview-minus">
                        <span><i class="fas fa-minus-circle"></i> Total Expenses</span>
                        <span id="incPrevExpense">₹ <asp:Literal ID="litTotalExpensesIncome" runat="server" Text="0.00"></asp:Literal></span>
                    </div>
                    <div class="exp-preview-divider"></div>
                    <div class="exp-preview-row exp-preview-net">
                        <span><i class="fas fa-scale-balanced"></i> Projected Net Balance</span>
                        <span id="incPrevNet">₹ 0.00</span>
                    </div>
                </div>

                <!-- Buttons -->
                <div class="exp-btn-row">
                    <asp:Button ID="btnAddIncome" runat="server" CssClass="exp-btn exp-btn-income"
                        Text="💰 Save Income" OnClick="btnAddIncome_Click" ValidationGroup="IncomeForm" />
                    <asp:Button ID="btnResetIncome" runat="server" CssClass="exp-btn exp-btn-secondary"
                        Text="Clear" OnClick="btnResetIncome_Click" CausesValidation="False" />
                </div>
            </div>
        </div>

        <!-- ════════════════════════════════════════════
             TAB 3 — OPENING BALANCE
        ════════════════════════════════════════════ -->
        <div id="openingBalance" class="exp-panel">
            <div class="exp-panel-inner">
                <h5 class="exp-section-title"><i class="fas fa-vault"></i> Opening Balance Entry</h5>
                <p class="exp-section-desc">Set or update the opening balance for a period. Net Balance = Opening Balance + Total Income − Total Expenses.</p>

                <div class="exp-form-grid">
                    <!-- Period Month/Year -->
                    <div class="exp-form-group">
                        <label class="exp-label"><i class="fas fa-calendar-check"></i> Period Month <span class="req">*</span></label>
                        <asp:TextBox ID="txtOBMonth" runat="server" CssClass="exp-input" TextMode="Month"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvOBMonth" runat="server" ControlToValidate="txtOBMonth"
                            ErrorMessage="Period is required" CssClass="exp-error" ValidationGroup="OBForm" Display="Dynamic" />
                    </div>

                    <!-- Opening Balance Amount -->
                    <div class="exp-form-group">
                        <label class="exp-label"><i class="fas fa-indian-rupee-sign"></i> Opening Balance Amount <span class="req">*</span></label>
                        <asp:TextBox ID="txtOpeningBalance" runat="server" CssClass="exp-input"
                            placeholder="Enter opening balance" TextMode="Number" step="0.01"
                            oninput="previewBalance()"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvOB" runat="server" ControlToValidate="txtOpeningBalance"
                            ErrorMessage="Amount is required" CssClass="exp-error" ValidationGroup="OBForm" Display="Dynamic" />
                    </div>

                    <!-- Remarks -->
                    <div class="exp-form-group exp-full-width">
                        <label class="exp-label"><i class="fas fa-pen-to-square"></i> Remarks <span class="exp-optional">(optional)</span></label>
                        <asp:TextBox ID="txtOBRemarks" runat="server" CssClass="exp-input"
                            placeholder="e.g. April 2025 opening balance" TextMode="SingleLine"></asp:TextBox>
                    </div>
                </div>

                <!-- Live Preview -->
                <div class="exp-balance-preview" id="balancePreview" style="display:none;">
                    <div class="exp-preview-row">
                        <span><i class="fas fa-vault"></i> Opening Balance</span>
                        <span id="prevOpening">₹ 0.00</span>
                    </div>
                    <div class="exp-preview-row exp-preview-plus">
                        <span><i class="fas fa-plus-circle"></i> Total Income</span>
                        <span id="prevIncome">₹ <asp:Literal ID="litTotalIncome" runat="server" Text="0.00"></asp:Literal></span>
                    </div>
                    <div class="exp-preview-row exp-preview-minus">
                        <span><i class="fas fa-minus-circle"></i> Total Expenses</span>
                        <span id="prevExpenses">₹ <asp:Literal ID="litTotalExpenses" runat="server" Text="0.00"></asp:Literal></span>
                    </div>
                    <div class="exp-preview-divider"></div>
                    <div class="exp-preview-row exp-preview-net">
                        <span><i class="fas fa-scale-balanced"></i> Net Balance</span>
                        <span id="prevNet">₹ 0.00</span>
                    </div>
                </div>

                <!-- Opening Balance History Grid -->
                <div class="exp-ob-history mt-4">
                    <h6 class="exp-sub-title"><i class="fas fa-clock-rotate-left"></i> Opening Balance History</h6>
                    <div class="table-responsive">
                        <asp:GridView ID="gvOpeningBalance" runat="server" CssClass="exp-table"
                            AutoGenerateColumns="False" OnRowCommand="gvOpeningBalance_RowCommand">
                            <Columns>
                                <asp:BoundField DataField="OBId" HeaderText="ID" Visible="False" />
                                <asp:BoundField DataField="PeriodMonth" HeaderText="Period" DataFormatString="{0:MMM yyyy}" />
                                <asp:BoundField DataField="OpeningAmount" HeaderText="Opening Balance (₹)" DataFormatString="{0:N2}" />
                                <asp:BoundField DataField="Remarks" HeaderText="Remarks" />
                                <asp:BoundField DataField="CreatedDate" HeaderText="Created On" DataFormatString="{0:dd/MM/yyyy}" />
                                <asp:TemplateField HeaderText="Actions">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lbEditOB" runat="server" CommandName="EditOB"
                                            CommandArgument='<%# Eval("OBId") %>' CssClass="exp-btn-sm exp-btn-edit">
                                            <i class="fas fa-pen"></i>
                                        </asp:LinkButton>
                                        <asp:LinkButton ID="lbDeleteOB" runat="server" CommandName="DeleteOB"
                                            CommandArgument='<%# Eval("OBId") %>' CssClass="exp-btn-sm exp-btn-del"
                                            OnClientClick="return confirm('Delete this opening balance entry?');">
                                            <i class="fas fa-trash"></i>
                                        </asp:LinkButton>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                            <EmptyDataTemplate>
                                <div class="exp-empty"><i class="fas fa-inbox"></i> No opening balance entries found.</div>
                            </EmptyDataTemplate>
                        </asp:GridView>
                    </div>
                </div>

                <!-- Buttons -->
                <div class="exp-btn-row">
                    <asp:Button ID="btnSaveOB" runat="server" CssClass="exp-btn exp-btn-primary"
                        Text="Save Opening Balance" OnClick="btnSaveOB_Click" ValidationGroup="OBForm" />
                    <asp:Button ID="btnResetOB" runat="server" CssClass="exp-btn exp-btn-secondary"
                        Text="Clear" OnClick="btnResetOB_Click" CausesValidation="False" />
                </div>
            </div>
        </div>

        <!-- ════════════════════════════════════════════
             TAB 4 — VIEW EXPENSES
        ════════════════════════════════════════════ -->
        <div id="viewExpense" class="exp-panel">
            <div class="exp-panel-inner">

                <!-- Filter Bar -->
                <div class="exp-filter-bar">
                    <h5 class="exp-filter-title"><i class="fas fa-filter"></i> Filter Expenses</h5>
                    <div class="exp-filter-grid">
                        <div class="exp-form-group">
                            <label class="exp-label exp-label-light"><i class="fas fa-calendar-minus"></i> From Date</label>
                            <asp:TextBox ID="txtFilterFromDate" runat="server" CssClass="exp-input" TextMode="Date"></asp:TextBox>
                        </div>
                        <div class="exp-form-group">
                            <label class="exp-label exp-label-light"><i class="fas fa-calendar-plus"></i> To Date</label>
                            <asp:TextBox ID="txtFilterToDate" runat="server" CssClass="exp-input" TextMode="Date"></asp:TextBox>
                        </div>
                        <div class="exp-form-group">
                            <label class="exp-label exp-label-light"><i class="fas fa-tags"></i> Category</label>
                            <asp:DropDownList ID="ddlFilterCategory" runat="server" CssClass="exp-input exp-select">
                                <asp:ListItem Value="">-- All Categories --</asp:ListItem>
                                <asp:ListItem Value="Tea">Tea</asp:ListItem>
                                <asp:ListItem Value="Salary">Salary</asp:ListItem>
                                <asp:ListItem Value="Rent">Rent</asp:ListItem>
                                <asp:ListItem Value="Utilities">Utilities</asp:ListItem>
                                <asp:ListItem Value="Transport">Transport</asp:ListItem>
                                <asp:ListItem Value="Supplies">Supplies</asp:ListItem>
                                <asp:ListItem Value="Maintenance">Maintenance</asp:ListItem>
                                <asp:ListItem Value="Other">Other</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="exp-form-group exp-filter-btn-wrap">
                            <asp:Button ID="btnFilterExpense" runat="server" CssClass="exp-btn exp-btn-primary exp-btn-full"
                                Text="Search" OnClick="btnFilterExpense_Click" />
                        </div>
                    </div>
                </div>

                <!-- Export -->
                <div class="exp-toolbar">
                    <button class="exp-btn exp-btn-ghost" type="button" onclick="exportToExcel('gvExpense')">
                        <i class="fas fa-file-excel"></i> Export Excel
                    </button>
                    <button class="exp-btn exp-btn-ghost" type="button" onclick="window.print()">
                        <i class="fas fa-print"></i> Print
                    </button>
                </div>

                <!-- Grid -->
                <div class="table-responsive">
                    <asp:GridView ID="gvExpense" runat="server" CssClass="exp-table"
                        AutoGenerateColumns="False" OnRowCommand="gvExpense_RowCommand"
                        OnRowDataBound="gvExpense_RowDataBound" AllowPaging="True" PageSize="10"
                        OnPageIndexChanging="gvExpense_PageIndexChanging">
                        <Columns>
                            <asp:BoundField DataField="ExpenseId" HeaderText="ID" Visible="False" />
                            <asp:BoundField DataField="ExpenseId" HeaderText="#" />
                            <asp:BoundField DataField="ExpenseDate" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}" />
                            <asp:BoundField DataField="ExpenseCategory" HeaderText="Category" />
                            <asp:BoundField DataField="ItemName" HeaderText="Item" />
                            <asp:BoundField DataField="Quantity" HeaderText="Qty" DataFormatString="{0:F2}" />
                            <asp:BoundField DataField="UnitPrice" HeaderText="Unit ₹" DataFormatString="{0:N2}" />
                            <asp:BoundField DataField="TotalAmount" HeaderText="Total ₹" DataFormatString="{0:N2}" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton ID="lbEdit" runat="server" CommandName="EditExpense"
                                        CommandArgument='<%# Eval("ExpenseId") %>' CssClass="exp-btn-sm exp-btn-edit" ToolTip="Edit">
                                        <i class="fas fa-pen"></i>
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="lbDelete" runat="server" CommandName="DeleteExpense"
                                        CommandArgument='<%# Eval("ExpenseId") %>' CssClass="exp-btn-sm exp-btn-del" ToolTip="Delete"
                                        OnClientClick="return confirm('Delete this expense?');">
                                        <i class="fas fa-trash"></i>
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <EmptyDataTemplate>
                            <div class="exp-empty"><i class="fas fa-inbox"></i> No expenses found for the selected period.</div>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </div>

                <!-- Footer totals -->
                <div class="exp-view-footer exp-footer-expense">
                    <span><i class="fas fa-sigma"></i> Total Expenses for Period:
                        <strong>₹ <asp:Label ID="lblFilterTotal" runat="server" Text="0.00"></asp:Label></strong>
                    </span>
                </div>
            </div>
        </div>

        <!-- ════════════════════════════════════════════
             TAB 5 — VIEW INCOME  (NEW)
        ════════════════════════════════════════════ -->
        <div id="viewIncome" class="exp-panel">
            <div class="exp-panel-inner">

                <!-- Filter Bar -->
                <div class="exp-filter-bar exp-filter-bar-income">
                    <h5 class="exp-filter-title"><i class="fas fa-filter"></i> Filter Income</h5>
                    <div class="exp-filter-grid">
                        <div class="exp-form-group">
                            <label class="exp-label exp-label-light"><i class="fas fa-calendar-minus"></i> From Date</label>
                            <asp:TextBox ID="txtIncomeFilterFrom" runat="server" CssClass="exp-input" TextMode="Date"></asp:TextBox>
                        </div>
                        <div class="exp-form-group">
                            <label class="exp-label exp-label-light"><i class="fas fa-calendar-plus"></i> To Date</label>
                            <asp:TextBox ID="txtIncomeFilterTo" runat="server" CssClass="exp-input" TextMode="Date"></asp:TextBox>
                        </div>
                        <div class="exp-form-group">
                            <label class="exp-label exp-label-light"><i class="fas fa-tags"></i> Source</label>
                            <asp:DropDownList ID="ddlIncomeFilterSource" runat="server" CssClass="exp-input exp-select">
                                <asp:ListItem Value="">-- All Sources --</asp:ListItem>
                                <asp:ListItem Value="Salary">Salary</asp:ListItem>
                                <asp:ListItem Value="Business">Business</asp:ListItem>
                                <asp:ListItem Value="Freelance">Freelance</asp:ListItem>
                                <asp:ListItem Value="Rental">Rental Income</asp:ListItem>
                                <asp:ListItem Value="Interest">Interest / Investment</asp:ListItem>
                                <asp:ListItem Value="Bonus">Bonus</asp:ListItem>
                                <asp:ListItem Value="Loan Recovery">Loan Recovery</asp:ListItem>
                                <asp:ListItem Value="Other">Other</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="exp-form-group exp-filter-btn-wrap">
                            <asp:Button ID="btnFilterIncome" runat="server" CssClass="exp-btn exp-btn-income exp-btn-full"
                                Text="Search" OnClick="btnFilterIncome_Click" />
                        </div>
                    </div>
                </div>

                <!-- Export -->
                <div class="exp-toolbar">
                    <button class="exp-btn exp-btn-ghost" type="button" onclick="exportToExcel('gvIncome')">
                        <i class="fas fa-file-excel"></i> Export Excel
                    </button>
                    <button class="exp-btn exp-btn-ghost" type="button" onclick="window.print()">
                        <i class="fas fa-print"></i> Print
                    </button>
                </div>

                <!-- Grid -->
                <div class="table-responsive">
                    <asp:GridView ID="gvIncome" runat="server" CssClass="exp-table"
                        AutoGenerateColumns="False" OnRowCommand="gvIncome_RowCommand"
                        OnRowDataBound="gvIncome_RowDataBound" AllowPaging="True" PageSize="10"
                        OnPageIndexChanging="gvIncome_PageIndexChanging">
                        <Columns>
                            <asp:BoundField DataField="IncomeId" HeaderText="ID" Visible="False" />
                            <asp:BoundField DataField="IncomeId" HeaderText="#" />
                            <asp:BoundField DataField="IncomeDate" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}" />
                            <asp:BoundField DataField="IncomeSource" HeaderText="Source" />
                            <asp:BoundField DataField="Description" HeaderText="Description" />
                            <asp:BoundField DataField="IncomeAmount" HeaderText="Amount ₹" DataFormatString="{0:N2}" />
                            <asp:BoundField DataField="Remarks" HeaderText="Remarks" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton ID="lbEditIncome" runat="server" CommandName="EditIncome"
                                        CommandArgument='<%# Eval("IncomeId") %>' CssClass="exp-btn-sm exp-btn-edit" ToolTip="Edit">
                                        <i class="fas fa-pen"></i>
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="lbDeleteIncome" runat="server" CommandName="DeleteIncome"
                                        CommandArgument='<%# Eval("IncomeId") %>' CssClass="exp-btn-sm exp-btn-del" ToolTip="Delete"
                                        OnClientClick="return confirm('Delete this income entry?');">
                                        <i class="fas fa-trash"></i>
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <EmptyDataTemplate>
                            <div class="exp-empty"><i class="fas fa-inbox"></i> No income records found for the selected period.</div>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </div>

                <!-- Footer totals -->
                <div class="exp-view-footer exp-footer-income">
                    <span><i class="fas fa-sigma"></i> Total Income for Period:
                        <strong>₹ <asp:Label ID="lblIncomeFilterTotal" runat="server" Text="0.00"></asp:Label></strong>
                    </span>
                </div>
            </div>
        </div>

    </div><!-- /exp-wrapper -->

    <!-- ═══════════════════════════════════════════════
         STYLES
    ═══════════════════════════════════════════════ -->
    <style>
        /* ── Root Variables ── */
        :root {
            --exp-primary:    #1a1f5e;
            --exp-accent:     #f7931e;
            --exp-accent2:    #00c896;
            --exp-income:     #059669;      /* green for income */
            --exp-income-bg:  #d1fae5;
            --exp-danger:     #e63946;
            --exp-soft:       #f0f2ff;
            --exp-card:       #ffffff;
            --exp-border:     #e2e6f0;
            --exp-text:       #1e2235;
            --exp-muted:      #7b849b;
            --exp-radius:     14px;
            --exp-radius-sm:  8px;
            --exp-shadow:     0 4px 24px rgba(26,31,94,0.10);
            --exp-shadow-lg:  0 8px 40px rgba(26,31,94,0.15);
            --exp-font:       'Nunito', sans-serif;
            --exp-mono:       'Fira Mono', monospace;
        }

        * { box-sizing: border-box; }
        body { font-family: var(--exp-font); color: var(--exp-text); background: #eef0f8; }

        .exp-wrapper { max-width: 1100px; margin: 20px auto; padding: 0 12px 40px; }

        /* ── Page Header ── */
        .exp-page-header {
            display: flex; align-items: center; justify-content: space-between;
            flex-wrap: wrap; gap: 12px; background: var(--exp-primary);
            border-radius: var(--exp-radius); padding: 22px 28px;
            margin-bottom: 20px; box-shadow: var(--exp-shadow-lg);
        }
        .exp-header-left { display: flex; align-items: center; gap: 16px; }
        .exp-header-icon {
            width: 54px; height: 54px; background: rgba(255,255,255,0.15);
            border-radius: 14px; display: flex; align-items: center;
            justify-content: center; font-size: 24px; color: #fff;
        }
        .exp-page-title { margin: 0; font-size: 22px; font-weight: 800; color: #fff; }
        .exp-page-sub   { margin: 2px 0 0; font-size: 13px; color: rgba(255,255,255,0.65); }
        .exp-date-badge {
            background: rgba(255,255,255,0.15); color: #fff; border-radius: 20px;
            padding: 6px 14px; font-size: 13px; font-weight: 600;
        }

        /* ── Summary Cards ── */
        .exp-summary-row {
            display: grid; grid-template-columns: repeat(4, 1fr);
            gap: 14px; margin-bottom: 20px;
        }
        .exp-sum-card {
            background: var(--exp-card); border-radius: var(--exp-radius);
            padding: 18px; display: flex; align-items: center; gap: 14px;
            box-shadow: var(--exp-shadow); border-top: 4px solid transparent;
            transition: transform .2s;
        }
        .exp-sum-card:hover { transform: translateY(-3px); }
        .exp-sum-opening  { border-top-color: var(--exp-primary); }
        .exp-sum-income   { border-top-color: var(--exp-income); }
        .exp-sum-expense  { border-top-color: var(--exp-danger); }
        .exp-sum-balance  { border-top-color: var(--exp-accent2); }
        .exp-sum-icon {
            width: 48px; height: 48px; border-radius: 12px;
            display: flex; align-items: center; justify-content: center; font-size: 20px;
        }
        .exp-sum-opening .exp-sum-icon { background: #eef0ff; color: var(--exp-primary); }
        .exp-sum-income  .exp-sum-icon { background: var(--exp-income-bg); color: var(--exp-income); }
        .exp-sum-expense .exp-sum-icon { background: #ffeef0; color: var(--exp-danger); }
        .exp-sum-balance .exp-sum-icon { background: #e6fff8; color: var(--exp-accent2); }
        .exp-sum-body   { display: flex; flex-direction: column; }
        .exp-sum-label  { font-size: 11px; font-weight: 700; color: var(--exp-muted); text-transform: uppercase; letter-spacing: .5px; }
        .exp-sum-value  { font-size: 18px; font-weight: 800; color: var(--exp-text); font-family: var(--exp-mono); }
        .exp-income-value { color: var(--exp-income); }
        .exp-expense-value{ color: var(--exp-danger); }
        .exp-net-value    { color: var(--exp-accent2); }

        /* ── Alert ── */
        .exp-alert {
            display: block !important; border-radius: var(--exp-radius-sm);
            padding: 12px 18px; font-weight: 600; margin-bottom: 16px;
            animation: expSlideIn .35s ease;
        }
        .alert-success { background: #d1f7e8; color: #0d6640; border-left: 4px solid var(--exp-accent2); }
        .alert-danger  { background: #fde8ea; color: #9b1c28; border-left: 4px solid var(--exp-danger); }

        /* ── Tabs ── */
        .exp-tabs {
            display: flex; gap: 6px; background: var(--exp-card);
            border-radius: var(--exp-radius); padding: 6px;
            box-shadow: var(--exp-shadow); margin-bottom: 16px; overflow-x: auto;
        }
        .exp-tab-btn {
            flex: 1; min-width: 110px; background: transparent; border: none;
            padding: 10px 14px; border-radius: 10px;
            font-family: var(--exp-font); font-size: 13px; font-weight: 700;
            color: var(--exp-muted); cursor: pointer;
            display: flex; align-items: center; justify-content: center; gap: 6px;
            transition: all .2s; white-space: nowrap;
        }
        .exp-tab-btn:hover { background: var(--exp-soft); color: var(--exp-primary); }
        .exp-tab-btn.active { background: var(--exp-primary); color: #fff; box-shadow: 0 3px 10px rgba(26,31,94,0.25); }

        /* ── Panels ── */
        .exp-panel { display: none; }
        .exp-panel.active { display: block; animation: expSlideIn .3s ease; }
        .exp-panel-inner {
            background: var(--exp-card); border-radius: var(--exp-radius);
            padding: 28px; box-shadow: var(--exp-shadow);
        }

        /* ── Section Titles ── */
        .exp-section-title {
            font-size: 16px; font-weight: 800; color: var(--exp-primary);
            margin: 0 0 18px; display: flex; align-items: center; gap: 8px;
        }
        .exp-section-title i { color: var(--exp-accent); }
        .exp-income-title i  { color: var(--exp-income); }
        .exp-section-desc { color: var(--exp-muted); font-size: 13px; margin: -10px 0 18px; }
        .exp-sub-title { font-size: 14px; font-weight: 700; color: var(--exp-primary); margin-bottom: 12px; }

        /* ── Form Grid ── */
        .exp-form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
        .exp-full-width { grid-column: 1 / -1; }
        .exp-form-group { display: flex; flex-direction: column; gap: 6px; }

        /* ── Labels ── */
        .exp-label {
            font-size: 13px; font-weight: 700; color: var(--exp-text);
            display: flex; align-items: center; gap: 6px;
        }
        .exp-label i { color: var(--exp-accent); font-size: 12px; }
        .exp-label-light { color: #fff !important; }
        .exp-label-light i { color: rgba(255,255,255,.7) !important; }
        .req { color: var(--exp-danger); }
        .exp-optional { color: var(--exp-muted); font-size: 11px; font-weight: 400; }
        .exp-error { color: var(--exp-danger); font-size: 12px; font-weight: 600; margin-top: 2px; }

        /* ── Inputs ── */
        .exp-input {
            width: 100%; border: 2px solid var(--exp-border);
            border-radius: var(--exp-radius-sm); padding: 10px 14px;
            font-family: var(--exp-font); font-size: 14px; color: var(--exp-text);
            background: #fafbff; transition: border-color .2s, box-shadow .2s; outline: none;
        }
        .exp-input:focus {
            border-color: var(--exp-primary);
            box-shadow: 0 0 0 3px rgba(26,31,94,0.08); background: #fff;
        }
        .exp-input::placeholder { color: #c4c8d8; }
        .exp-select {
            appearance: none; -webkit-appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 12 12'%3E%3Cpath fill='%237b849b' d='M6 8L1 3h10z'/%3E%3C/svg%3E");
            background-repeat: no-repeat; background-position: right 14px center; padding-right: 36px;
        }
        .exp-textarea { resize: vertical; }

        /* ── Total Display ── */
        .exp-total-display {
            border: 2px solid var(--exp-primary); border-radius: var(--exp-radius-sm);
            padding: 10px 14px; background: var(--exp-soft);
            font-family: var(--exp-mono); font-size: 18px; font-weight: 700;
            color: var(--exp-primary); min-height: 44px; display: flex; align-items: center;
        }
        .exp-total-income {
            border-color: var(--exp-income); background: var(--exp-income-bg);
            color: var(--exp-income);
        }
        .exp-total-expense {
            border-color: var(--exp-danger); background: #ffeef0;
            color: var(--exp-danger);
        }

        /* ── Buttons ── */
        .exp-btn-row { display: flex; gap: 10px; margin-top: 22px; flex-wrap: wrap; }
        .exp-btn {
            padding: 11px 24px; border-radius: var(--exp-radius-sm);
            font-family: var(--exp-font); font-size: 14px; font-weight: 700;
            border: none; cursor: pointer; transition: all .2s;
            display: inline-flex; align-items: center; gap: 7px;
        }
        .exp-btn-primary {
            background: var(--exp-primary); color: #fff;
            box-shadow: 0 3px 12px rgba(26,31,94,0.25);
        }
        .exp-btn-primary:hover { background: #151944; transform: translateY(-1px); }
        .exp-btn-income {
            background: var(--exp-income); color: #fff;
            box-shadow: 0 3px 12px rgba(5,150,105,0.25);
        }
        .exp-btn-income:hover { background: #047857; transform: translateY(-1px); }
        .exp-btn-danger {
            background: var(--exp-danger); color: #fff;
            box-shadow: 0 3px 12px rgba(230,57,70,0.25);
        }
        .exp-btn-danger:hover { background: #c62333; transform: translateY(-1px); }
        .exp-btn-secondary { background: #eef0f8; color: var(--exp-text); }
        .exp-btn-secondary:hover { background: #e2e5f0; }
        .exp-btn-ghost {
            background: transparent; color: var(--exp-primary);
            border: 2px solid var(--exp-border); font-size: 13px; padding: 7px 14px;
        }
        .exp-btn-ghost:hover { background: var(--exp-soft); border-color: var(--exp-primary); }
        .exp-btn-full { width: 100%; justify-content: center; }

        /* ── Small Action Buttons ── */
        .exp-btn-sm {
            padding: 5px 10px; border-radius: 6px; font-size: 13px; font-weight: 700;
            border: none; cursor: pointer; display: inline-flex; align-items: center; gap: 4px; transition: all .2s;
        }
        .exp-btn-edit { background: #dbeafe; color: #1d4ed8; }
        .exp-btn-edit:hover { background: #1d4ed8; color: #fff; }
        .exp-btn-del  { background: #fee2e2; color: var(--exp-danger); margin-left: 4px; }
        .exp-btn-del:hover { background: var(--exp-danger); color: #fff; }

        /* ── Filter Bar ── */
        .exp-filter-bar {
            background: var(--exp-primary); border-radius: var(--exp-radius);
            padding: 20px 24px; margin-bottom: 18px;
        }
        .exp-filter-bar-income { background: var(--exp-income); }
        .exp-filter-title { font-size: 15px; font-weight: 800; color: #fff; margin: 0 0 14px; }
        .exp-filter-title i { color: rgba(255,255,255,0.7); }
        .exp-filter-grid {
            display: grid; grid-template-columns: 1fr 1fr 1fr auto;
            gap: 12px; align-items: end;
        }
        .exp-filter-btn-wrap { display: flex; align-items: flex-end; }

        /* ── Toolbar ── */
        .exp-toolbar { display: flex; gap: 8px; margin-bottom: 14px; }

        /* ── Table ── */
        .exp-table { width: 100%; border-collapse: collapse; font-size: 14px; background: var(--exp-card); }
        .exp-table thead tr { background: var(--exp-primary); color: #fff; }
        .exp-table thead th {
            padding: 13px 14px; font-weight: 700; font-size: 12px;
            text-transform: uppercase; letter-spacing: .4px; border: none; white-space: nowrap;
        }
        .exp-table tbody tr { border-bottom: 1px solid var(--exp-border); transition: background .15s; }
        .exp-table tbody tr:hover { background: var(--exp-soft); }
        .exp-table tbody td { padding: 12px 14px; color: var(--exp-text); vertical-align: middle; }
        .exp-table tbody tr:last-child { border-bottom: none; }

        /* ── Income table header green ── */
        #viewIncome .exp-table thead tr { background: var(--exp-income); }

        /* ── Empty State ── */
        .exp-empty {
            text-align: center; padding: 32px; color: var(--exp-muted);
            font-size: 15px; display: flex; align-items: center; justify-content: center; gap: 8px;
        }

        /* ── View Footer ── */
        .exp-view-footer {
            margin-top: 14px; padding: 12px 16px;
            background: var(--exp-soft); border-radius: var(--exp-radius-sm);
            font-size: 14px; font-weight: 600; color: var(--exp-primary);
        }
        .exp-footer-income { color: var(--exp-income); background: var(--exp-income-bg); }

        /* ── Balance Preview ── */
        .exp-balance-preview {
            background: var(--exp-soft); border-radius: var(--exp-radius);
            padding: 20px 24px; margin-top: 20px;
            border: 2px dashed var(--exp-primary);
        }
        .exp-income-preview { border-color: var(--exp-income); background: var(--exp-income-bg); }
        .exp-preview-row {
            display: flex; justify-content: space-between; align-items: center;
            padding: 8px 0; font-size: 14px; font-weight: 600;
        }
        .exp-preview-row i { color: var(--exp-primary); margin-right: 6px; }
        .exp-preview-plus { color: var(--exp-income); }
        .exp-preview-plus i { color: var(--exp-income); }
        .exp-preview-minus { color: var(--exp-danger); }
        .exp-preview-minus i { color: var(--exp-danger); }
        .exp-preview-divider { height: 2px; background: var(--exp-border); margin: 8px 0; }
        .exp-preview-net { font-size: 18px; font-weight: 800; color: var(--exp-accent2); font-family: var(--exp-mono); }

        /* ── OB History ── */
        .exp-ob-history { border-top: 2px solid var(--exp-border); padding-top: 22px; }

        /* ── Animation ── */
        @keyframes expSlideIn {
            from { opacity: 0; transform: translateY(10px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        /* ── Mobile ── */
        @media (max-width: 900px) {
            .exp-summary-row { grid-template-columns: repeat(2,1fr); }
        }
        @media (max-width: 768px) {
            .exp-wrapper { padding: 0 8px 30px; margin-top: 10px; }
            .exp-page-header { padding: 16px 18px; }
            .exp-page-title  { font-size: 16px; }
            .exp-header-icon { width: 42px; height: 42px; font-size: 18px; }
            .exp-summary-row { grid-template-columns: 1fr 1fr; gap: 10px; }
            .exp-tabs { gap: 4px; padding: 4px; }
            .exp-tab-btn { font-size: 12px; padding: 9px 8px; min-width: 60px; }
            .exp-tab-btn span { display: none; }
            .exp-panel-inner { padding: 16px; }
            .exp-form-grid { grid-template-columns: 1fr; }
            .exp-full-width { grid-column: 1; }
            .exp-filter-grid { grid-template-columns: 1fr; }
            .exp-filter-btn-wrap { width: 100%; }
            .exp-btn-row { flex-direction: column; }
            .exp-btn { width: 100%; justify-content: center; }
            .exp-table { font-size: 12px; }
            .exp-table thead th, .exp-table tbody td { padding: 9px 10px; }
            .exp-toolbar { flex-wrap: wrap; }
        }
        @media (max-width: 480px) {
            .exp-page-header { flex-direction: column; align-items: flex-start; }
            .exp-summary-row { grid-template-columns: 1fr; }
        }
        @media print {
            .exp-tabs, .exp-filter-bar, .exp-btn-row,
            .exp-toolbar, .exp-page-header { display: none !important; }
            .exp-panel { display: block !important; }
            .exp-sum-card { box-shadow: none; border: 1px solid #ccc; }
            body { background: #fff; }
        }
    </style>

    <!-- ═══════════════════════════════════════════════
         JAVASCRIPT
    ═══════════════════════════════════════════════ -->
    <script>
        /* ── Today's date ── */
        document.getElementById('todayDate').textContent =
            new Date().toLocaleDateString('en-IN', { day: '2-digit', month: 'short', year: 'numeric' });

        /* ── Tab Switching ── */
        function switchTab(panelId, btn) {
            document.querySelectorAll('.exp-panel').forEach(p => p.classList.remove('active'));
            document.querySelectorAll('.exp-tab-btn').forEach(b => b.classList.remove('active'));
            document.getElementById(panelId).classList.add('active');
            btn.classList.add('active');
        }

        /* ── Expense Total Calculation ── */
        function calculateTotal() {
            var qty = parseFloat(document.getElementById('<%= txtQty.ClientID %>').value) || 0;
            var price = parseFloat(document.getElementById('<%= txtUnitPrice.ClientID %>').value) || 0;
            var total = qty * price;
            document.getElementById('<%= lblTotalAmount.ClientID %>').innerText = '₹ ' + total.toFixed(2);
            document.getElementById('<%= hfTotalAmount.ClientID %>').value = total.toFixed(2);
        }

        /* ── Income Amount Live Display ── */
        function previewIncomeBalance() {
            var amt = parseFloat(document.getElementById('<%= txtIncomeAmount.ClientID %>').value) || 0;
            document.getElementById('<%= lblIncomeAmountDisplay.ClientID %>').innerText = '₹ ' + amt.toFixed(2);

            // Read current summary values for live net calculation
            var opening  = parseFloat(document.getElementById('<%= lblSumOpening.ClientID %>').innerText.replace(/,/g,'')) || 0;
            var income   = parseFloat(document.getElementById('<%= lblSumIncome.ClientID %>').innerText.replace(/,/g,'')) || 0;
            var expenses = parseFloat(document.getElementById('<%= lblSumExpenses.ClientID %>').innerText.replace(/,/g,'')) || 0;
            var expText  = document.getElementById('<%= litTotalExpensesIncome.ClientID %>').innerText || '0';
            expenses     = parseFloat(expText.replace(/,/g,'')) || 0;

            var projectedIncome = income + amt;
            var net = opening + projectedIncome - expenses;

            document.getElementById('incPrevOpening').innerText = '₹ ' + opening.toFixed(2);
            document.getElementById('incPrevIncome').innerText  = '₹ ' + projectedIncome.toFixed(2);
            document.getElementById('incPrevNet').innerText     = '₹ ' + net.toFixed(2);

            var preview = document.getElementById('incomeBalancePreview');
            preview.style.display = amt > 0 ? 'block' : 'none';

            var netEl = document.getElementById('incPrevNet');
            netEl.style.color = net >= 0 ? 'var(--exp-income)' : 'var(--exp-danger)';
        }

        /* ── Opening Balance Live Preview ── */
        function previewBalance() {
            var ob       = parseFloat(document.getElementById('<%= txtOpeningBalance.ClientID %>').value) || 0;
            var expText  = document.getElementById('<%= litTotalExpenses.ClientID %>').innerText || '0';
            var incText  = document.getElementById('<%= litTotalIncome.ClientID %>').innerText || '0';
            var totalExp = parseFloat(expText.replace(/,/g,'')) || 0;
            var totalInc = parseFloat(incText.replace(/,/g,'')) || 0;
            var net      = ob + totalInc - totalExp;

            document.getElementById('prevOpening').innerText = '₹ ' + ob.toFixed(2);
            document.getElementById('prevNet').innerText     = '₹ ' + net.toFixed(2);

            var preview = document.getElementById('balancePreview');
            preview.style.display = ob > 0 ? 'block' : 'none';

            var netEl = document.getElementById('prevNet');
            netEl.style.color = net >= 0 ? 'var(--exp-accent2)' : 'var(--exp-danger)';
        }

        /* ── Export to Excel ── */
        function exportToExcel(gridId) {
            var table = document.querySelector('#' + gridId + ' table') || document.querySelector('.exp-table');
            if (!table) { alert('No data to export.'); return; }
            var html  = '<table border="1">' + table.innerHTML + '</table>';
            var blob  = new Blob([html], { type: 'application/vnd.ms-excel' });
            var url   = URL.createObjectURL(blob);
            var a     = document.createElement('a');
            a.href    = url;
            a.download = 'Export_' + new Date().toISOString().slice(0,10) + '.xls';
            a.click();
        }

        /* ── Date validation (no future dates) ── */
        window.addEventListener('DOMContentLoaded', function () {
            var today = new Date().toISOString().split('T')[0];

            var expDate = document.getElementById('<%= txtExpenseDate.ClientID %>');
            if (expDate) {
                expDate.addEventListener('change', function () {
                    if (this.value > today) { alert('Future dates are not allowed!'); this.value = ''; }
                });
            }

            var incDate = document.getElementById('<%= txtIncomeDate.ClientID %>');
            if (incDate) {
                incDate.addEventListener('change', function () {
                    if (this.value > today) { alert('Future dates are not allowed!'); this.value = ''; }
                });
            }

            /* Auto-attach calculate listeners */
            var qtyEl   = document.getElementById('<%= txtQty.ClientID %>');
            var priceEl = document.getElementById('<%= txtUnitPrice.ClientID %>');
            if (qtyEl)   qtyEl.addEventListener('input', calculateTotal);
            if (priceEl) priceEl.addEventListener('input', calculateTotal);

            var incAmtEl = document.getElementById('<%= txtIncomeAmount.ClientID %>');
            if (incAmtEl) incAmtEl.addEventListener('input', previewIncomeBalance);
        });
    </script>

    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>

</asp:Content>
