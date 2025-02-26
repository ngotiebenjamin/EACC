report 52203475 "Employee Statement"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employee Statement.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "No.";
            column(CompanyName; CompanyInformation.Name)
            {
            }
            column(CompanyPicture; CompanyInformation.Picture)
            {
            }
            column(CompanyAddress; CompanyInformation.Address)
            {
            }
            column(CompanyPhone; CompanyInformation."Phone No.")
            {
            }
            column(CompanyLocation; CompanyInformation.Location)
            {
            }
            column(CompanyEmail; CompanyInformation."E-Mail")
            {
            }
            column(CompanyWebsite; CompanyInformation."E-Mail")
            {
            }
            column(CompanyPostCode; CompanyInformation."Post Code")
            {
            }
            column(GratuityAmount; GratuityAmount)
            {
            }
            column(FullName_Employee; Employee."Full Name")
            {
            }
            column(No_Employee; Employee."No.")
            {
            }
            dataitem("Employee Ledger Entry"; "Employee Ledger Entry")
            {
                DataItemLink = "Employee No." = FIELD("No.");
                column(EntryNo_EmployeeLedgerEntry; "Employee Ledger Entry"."Entry No.")
                {
                }
                column(EmployeeNo_EmployeeLedgerEntry; "Employee Ledger Entry"."Employee No.")
                {
                }
                column(PostingDate_EmployeeLedgerEntry; "Employee Ledger Entry"."Posting Date")
                {
                }
                column(DocumentType_EmployeeLedgerEntry; "Employee Ledger Entry"."Document Type")
                {
                }
                column(DocumentNo_EmployeeLedgerEntry; "Employee Ledger Entry"."Document No.")
                {
                }
                column(Description_EmployeeLedgerEntry; "Employee Ledger Entry".Description)
                {
                }
                column(CurrencyCode_EmployeeLedgerEntry; "Employee Ledger Entry"."Currency Code")
                {
                }
                column(Amount_EmployeeLedgerEntry; "Employee Ledger Entry".Amount)
                {
                }
                column(RemainingAmount_EmployeeLedgerEntry; "Employee Ledger Entry"."Remaining Amount")
                {
                }
                column(OriginalAmtLCY_EmployeeLedgerEntry; "Employee Ledger Entry"."Original Amt. (LCY)")
                {
                }
                column(RemainingAmtLCY_EmployeeLedgerEntry; "Employee Ledger Entry"."Remaining Amt. (LCY)")
                {
                }
                column(AmountLCY_EmployeeLedgerEntry; "Employee Ledger Entry"."Amount (LCY)")
                {
                }
                column(EmployeePostingGroup_EmployeeLedgerEntry; "Employee Ledger Entry"."Employee Posting Group")
                {
                }
                column(GlobalDimension1Code_EmployeeLedgerEntry; "Employee Ledger Entry"."Global Dimension 1 Code")
                {
                }
                column(GlobalDimension2Code_EmployeeLedgerEntry; "Employee Ledger Entry"."Global Dimension 2 Code")
                {
                }
                column(SalespersPurchCode_EmployeeLedgerEntry; "Employee Ledger Entry"."Salespers./Purch. Code")
                {
                }
                column(UserID_EmployeeLedgerEntry; "Employee Ledger Entry"."User ID")
                {
                }
                column(SourceCode_EmployeeLedgerEntry; "Employee Ledger Entry"."Source Code")
                {
                }
                column(AppliestoDocType_EmployeeLedgerEntry; "Employee Ledger Entry"."Applies-to Doc. Type")
                {
                }
                column(AppliestoDocNo_EmployeeLedgerEntry; "Employee Ledger Entry"."Applies-to Doc. No.")
                {
                }
                column(Open_EmployeeLedgerEntry; "Employee Ledger Entry".Open)
                {
                }
                column(Positive_EmployeeLedgerEntry; "Employee Ledger Entry".Positive)
                {
                }
                column(ClosedbyEntryNo_EmployeeLedgerEntry; "Employee Ledger Entry"."Closed by Entry No.")
                {
                }
                column(ClosedatDate_EmployeeLedgerEntry; "Employee Ledger Entry"."Closed at Date")
                {
                }
                column(ClosedbyAmount_EmployeeLedgerEntry; "Employee Ledger Entry"."Closed by Amount")
                {
                }
                column(AppliestoID_EmployeeLedgerEntry; "Employee Ledger Entry"."Applies-to ID")
                {
                }
                column(JournalBatchName_EmployeeLedgerEntry; "Employee Ledger Entry"."Journal Batch Name")
                {
                }
                column(ReasonCode_EmployeeLedgerEntry; "Employee Ledger Entry"."Reason Code")
                {
                }
                column(BalAccountType_EmployeeLedgerEntry; "Employee Ledger Entry"."Bal. Account Type")
                {
                }
                column(BalAccountNo_EmployeeLedgerEntry; "Employee Ledger Entry"."Bal. Account No.")
                {
                }
                column(TransactionNo_EmployeeLedgerEntry; "Employee Ledger Entry"."Transaction No.")
                {
                }
                column(ClosedbyAmountLCY_EmployeeLedgerEntry; "Employee Ledger Entry"."Closed by Amount (LCY)")
                {
                }
                column(DebitAmount_EmployeeLedgerEntry; "Employee Ledger Entry"."Debit Amount")
                {
                }
                column(CreditAmount_EmployeeLedgerEntry; "Employee Ledger Entry"."Credit Amount")
                {
                }
                column(DebitAmountLCY_EmployeeLedgerEntry; "Employee Ledger Entry"."Debit Amount (LCY)")
                {
                }
                column(CreditAmountLCY_EmployeeLedgerEntry; "Employee Ledger Entry"."Credit Amount (LCY)")
                {
                }
                column(NoSeries_EmployeeLedgerEntry; "Employee Ledger Entry"."No. Series")
                {
                }
                column(OriginalAmount_EmployeeLedgerEntry; "Employee Ledger Entry"."Original Amount")
                {
                }
                column(DateFilter_EmployeeLedgerEntry; "Employee Ledger Entry"."Date Filter")
                {
                }
                column(AmounttoApply_EmployeeLedgerEntry; "Employee Ledger Entry"."Amount to Apply")
                {
                }
                column(ApplyingEntry_EmployeeLedgerEntry; "Employee Ledger Entry"."Applying Entry")
                {
                }
                column(Reversed_EmployeeLedgerEntry; "Employee Ledger Entry".Reversed)
                {
                }
                column(ReversedbyEntryNo_EmployeeLedgerEntry; "Employee Ledger Entry"."Reversed by Entry No.")
                {
                }
                column(ReversedEntryNo_EmployeeLedgerEntry; "Employee Ledger Entry"."Reversed Entry No.")
                {
                }
                column(CreditorNo_EmployeeLedgerEntry; "Employee Ledger Entry"."Creditor No.")
                {
                }
                column(PaymentReference_EmployeeLedgerEntry; "Employee Ledger Entry"."Payment Reference")
                {
                }
                column(PaymentMethodCode_EmployeeLedgerEntry; "Employee Ledger Entry"."Payment Method Code")
                {
                }
                column(MessagetoRecipient_EmployeeLedgerEntry; "Employee Ledger Entry"."Message to Recipient")
                {
                }
                column(ExportedtoPaymentFile_EmployeeLedgerEntry; "Employee Ledger Entry"."Exported to Payment File")
                {
                }
                column(DimensionSetID_EmployeeLedgerEntry; "Employee Ledger Entry"."Dimension Set ID")
                {
                }
            }

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        CompanyInformation: Record "Company Information";
        PeriodYear: Integer;
        GratuityAmount: Decimal;
        PayrollPeriods: Record "Payroll Periods";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
}

