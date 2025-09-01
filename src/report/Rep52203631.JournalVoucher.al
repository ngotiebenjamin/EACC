report 52203631 "Journal Voucher"
{
    Caption = 'Journal Voucher';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    ApplicationArea = all;
    RDLCLayout = './ssrs/JournalVoucher.rdl';

    dataset
    {
        dataitem(TypeOfEmployment; "Type Of Employment")
        {
            RequestFilterFields = "Type Of Employment";
            column(Type_Of_Employment; "Type Of Employment") { }

            trigger OnPreDataItem()
            var
                FilterText: Text;
            begin
                FilterText := '';
                if ShowPermanent then
                    FilterText += 'Permanent|';
                if ShowContract then
                    FilterText += 'Contract|';
                if ShowSecondment then
                    FilterText += 'Secondment|';
                if ShowAttachment then
                    FilterText += 'Seconded|'; // This is the OptionMember for "Attachment"
                if ShowCasual then
                    FilterText += 'Casual|';
                if ShowIntern then
                    FilterText += 'Intern|';
                if ShowShortTerm then
                    FilterText += 'Short Term|';
                if ShowBoard then
                    FilterText += 'Board|';

                if FilterText <> '' then begin
                    FilterText := CopyStr(FilterText, 1, StrLen(FilterText) - 1);
                    SetFilter("Type Of Employment", FilterText);
                end else begin
                    Error('Please select at least one employment type.');
                end;
            end;
        }
        dataitem(PayrollTransactionCode; "Payroll Transaction Code")
        {
            column(CompanyPicture; CompanyInfo.Picture) { }
            column(CompanyName; CompanyInfo.Name) { }
            column(CompanyAddress; CompanyInfo.Address) { }
            column(CompanyPhoneNo; CompanyInfo."Phone No.") { }
            column(CompanyEmail; CompanyInfo."E-Mail") { }
            column(CompanyCity; CompanyInfo.City) { }
            column(CompanyLocation; CompanyInfo."Location Code") { }
            column(CompanyVATReg; CompanyInfo."VAT Registration No.") { }
            column(CompanyPostCode; CompanyInfo."Post Code") { }
            column(Name; "Transaction Name") { }
            column(PeriodName; PeriodName) { }
            column(CreditAmount; CreditAmount) { }
            column(DebitAmount; DebitAmount) { }
            column(Journal_Parent_Code; "Journal Parent Code") { }
            column(AccountName; AccountName) { }

            trigger OnPreDataItem()
            var
                PayrollPeriodRec: Record "Payroll Periods";
            begin
                CompanyInfo.Get();
                CompanyInfo.CalcFields(Picture);
                if PayrollPeriodRec.Get(PayrollPeriod) then begin
                    PeriodName := PayrollPeriodRec."Period Name";
                end;
                PayrollTransactionCode.Reset();
                PayrollTransactionCode.SetCurrentKey("Journal Parent Code");
                PayrollTransactionCode.SetAscending("Journal Parent Code", true);
            end;

            trigger OnAfterGetRecord()
            begin
                if "Journal Parent Code" = '' then
                    CurrReport.Skip();
                AccountName := '';
                if GLAccountRec.Get("Journal Parent Code") then begin
                    AccountName := GLAccountRec.Name;
                end;
                CreditAmount := 0;
                DebitAmount := 0;
                PayrollPeriodTransaction.CalcFields("Payroll Transactions GL Acc", "Type of Employee");
                PayrollPeriodTransaction.SetRange("Payroll Transactions GL Acc", "Journal Parent Code");
                PayrollPeriodTransaction.SetRange("Payroll Period", PayrollPeriod);
                // Map Type Of Employment to Type of Employee Option values
                case TypeOfEmployment."Type Of Employment" of
                    TypeOfEmployment."Type Of Employment"::Permanent:
                        PayrollPeriodTransaction.SetRange("Type of Employee", PayrollPeriodTransaction."Type of Employee"::Permanent);
                    TypeOfEmployment."Type Of Employment"::Contract:
                        PayrollPeriodTransaction.SetRange("Type of Employee", PayrollPeriodTransaction."Type of Employee"::Contract);
                    TypeOfEmployment."Type Of Employment"::Secondment:
                        PayrollPeriodTransaction.SetRange("Type of Employee", PayrollPeriodTransaction."Type of Employee"::Secondment);
                    TypeOfEmployment."Type Of Employment"::Seconded: // For Attachment
                        PayrollPeriodTransaction.SetRange("Type of Employee", PayrollPeriodTransaction."Type of Employee"::Seconded);
                    TypeOfEmployment."Type Of Employment"::Intern:
                        PayrollPeriodTransaction.SetRange("Type of Employee", PayrollPeriodTransaction."Type of Employee"::Intern);
                    TypeOfEmployment."Type Of Employment"::Casual:
                        PayrollPeriodTransaction.SetRange("Type of Employee", PayrollPeriodTransaction."Type of Employee"::Casual);
                    TypeOfEmployment."Type Of Employment"::Board:
                        PayrollPeriodTransaction.SetRange("Type of Employee", PayrollPeriodTransaction."Type of Employee"::Board);
                    TypeOfEmployment."Type Of Employment"::"Short Term":
                        PayrollPeriodTransaction.SetRange("Type of Employee", PayrollPeriodTransaction."Type of Employee"::"Short Term");
                    else
                        PayrollPeriodTransaction.SetRange("Type of Employee", TypeOfEmployment."Type Of Employment");
                end;
                PayrollPeriodTransaction.SetFilter("Post As", '%1', PayrollPeriodTransaction."Post As"::Credit);
                if PayrollPeriodTransaction.FindSet() then begin
                    PayrollPeriodTransaction.CalcSums(Amount);
                    CreditAmount := PayrollPeriodTransaction.Amount;
                    DebitAmount := 0;
                end;
                PayrollPeriodTransaction.CalcFields("Payroll Transactions GL Acc", "Type of Employee");
                PayrollPeriodTransaction.SetRange("Payroll Transactions GL Acc", "Journal Parent Code");
                PayrollPeriodTransaction.SetRange("Payroll Period", PayrollPeriod);
                case TypeOfEmployment."Type Of Employment" of
                    TypeOfEmployment."Type Of Employment"::Permanent:
                        PayrollPeriodTransaction.SetRange("Type of Employee", PayrollPeriodTransaction."Type of Employee"::Permanent);
                    TypeOfEmployment."Type Of Employment"::Contract:
                        PayrollPeriodTransaction.SetRange("Type of Employee", PayrollPeriodTransaction."Type of Employee"::Contract);
                    TypeOfEmployment."Type Of Employment"::Secondment:
                        PayrollPeriodTransaction.SetRange("Type of Employee", PayrollPeriodTransaction."Type of Employee"::Secondment);
                    TypeOfEmployment."Type Of Employment"::Seconded: // For Attachment
                        PayrollPeriodTransaction.SetRange("Type of Employee", PayrollPeriodTransaction."Type of Employee"::Seconded);
                    TypeOfEmployment."Type Of Employment"::Intern:
                        PayrollPeriodTransaction.SetRange("Type of Employee", PayrollPeriodTransaction."Type of Employee"::Intern);
                    TypeOfEmployment."Type Of Employment"::Casual:
                        PayrollPeriodTransaction.SetRange("Type of Employee", PayrollPeriodTransaction."Type of Employee"::Casual);
                    TypeOfEmployment."Type Of Employment"::Board:
                        PayrollPeriodTransaction.SetRange("Type of Employee", PayrollPeriodTransaction."Type of Employee"::Board);
                    TypeOfEmployment."Type Of Employment"::"Short Term":
                        PayrollPeriodTransaction.SetRange("Type of Employee", PayrollPeriodTransaction."Type of Employee"::"Short Term");
                    else
                        PayrollPeriodTransaction.SetRange("Type of Employee", TypeOfEmployment."Type Of Employment");
                end;
                PayrollPeriodTransaction.SetFilter("Post As", '%1', PayrollPeriodTransaction."Post As"::Debit);
                if PayrollPeriodTransaction.FindSet() then begin
                    PayrollPeriodTransaction.CalcSums(Amount);
                    DebitAmount := PayrollPeriodTransaction.Amount;
                    CreditAmount := 0;
                end;
                if (CreditAmount = 0) and (DebitAmount = 0) then
                    CurrReport.Skip();
            end;
        }
    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group(Filters)
                {
                    Caption = 'Filters';
                    field(PayrollPeriod; PayrollPeriod)
                    {
                        ApplicationArea = All;
                        Caption = 'Payroll Period';
                        TableRelation = "Payroll Periods";
                        ToolTip = 'Select the payroll period for the report.';
                    }
                }
                group("Employment Types")
                {
                    Caption = 'Employment Types';
                    field(ShowPermanent; ShowPermanent)
                    {
                        ApplicationArea = All;
                        Caption = 'Permanent';
                        ToolTip = 'Include Permanent employees in the report.';
                    }
                    field(ShowContract; ShowContract)
                    {
                        ApplicationArea = All;
                        Caption = 'Contract';
                        ToolTip = 'Include Contract employees in the report.';
                    }
                    field(ShowSecondment; ShowSecondment)
                    {
                        ApplicationArea = All;
                        Caption = 'Secondment';
                        ToolTip = 'Include Secondment employees in the report.';
                    }
                    field(ShowAttachment; ShowAttachment)
                    {
                        ApplicationArea = All;
                        Caption = 'Attachment';
                        ToolTip = 'Include Attachment employees in the report.';
                    }
                    field(ShowCasual; ShowCasual)
                    {
                        ApplicationArea = All;
                        Caption = 'Casual';
                        ToolTip = 'Include Casual employees in the report.';
                    }
                    field(ShowIntern; ShowIntern)
                    {
                        ApplicationArea = All;
                        Caption = 'Intern';
                        ToolTip = 'Include Intern employees in the report.';
                    }
                    field(ShowShortTerm; ShowShortTerm)
                    {
                        ApplicationArea = All;
                        Caption = 'Short-term';
                        ToolTip = 'Include Short-term employees in the report.';
                    }
                    field(ShowBoard; ShowBoard)
                    {
                        ApplicationArea = All;
                        Caption = 'Board';
                        ToolTip = 'Include Board employees in the report.';
                    }
                }
            }
        }

        trigger OnQueryClosePage(CloseAction: Action): Boolean
        begin
            if CloseAction = Action::OK then
                if not (ShowPermanent or ShowContract or ShowSecondment or ShowAttachment or ShowCasual or ShowIntern or ShowShortTerm or ShowBoard) then
                    Error('Please select at least one employment type.');
            exit(true);
        end;
    }

    var
        DebitAmount: Decimal;
        CreditAmount: Decimal;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollPeriod: Date;
        NewDate: Date;
        CompanyInfo: Record "Company Information";
        ResponsibilityCenter: Record "Responsibility Center";
        CompanyAddr: array[8] of Text[100];
        PeriodName: Code[50];
        AccountName: Code[100];
        GLAccountRec: Record "G/L Account";
        ShowPermanent: Boolean;
        ShowContract: Boolean;
        ShowSecondment: Boolean;
        ShowAttachment: Boolean;
        ShowCasual: Boolean;
        ShowIntern: Boolean;
        ShowShortTerm: Boolean;
        ShowBoard: Boolean;
}