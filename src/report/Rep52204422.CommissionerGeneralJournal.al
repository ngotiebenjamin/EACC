report 52204422 "Commissioner General Journal"
{
    Caption = 'Commissioner General Journal';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    RDLCLayout = './ssrs/CommissionerGeneralJournal.rdl';
    UseRequestPage = true;
    PreviewMode = PrintLayout;
    dataset
    {
        dataitem("Request Header"; "Request Header")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.";
            column(CompanyPicture; CompanyInfo.Picture)
            {

            }
            column(CompanyAddress1; CompanyAddr[1])
            {
            }
            column(CompanyAddress2; CompanyAddr[2])
            {
            }
            column(CompanyAddress3; CompanyAddr[3])
            {
            }
            column(CompanyAddress4; CompanyAddr[4])
            {
            }
            column(CompanyAddress5; CompanyAddr[5])
            {
            }
            column(CompanyAddress6; CompanyAddr[6])
            {
            }
            column(CompanyAddress7; CompanyAddr[7])
            {
            }
            column(CompanyAddress8; CompanyAddr[8])
            {
            }
            column(PeriodName; PeriodName)
            {

            }
            column(No_; "No.")
            {

            }
            column(Purpose; Purpose)
            {
            }
            column(PayrollPeriod; "Payroll Period")
            {
            }
            column(Title; Title)
            {
            }

            dataitem(CasualPayrollEntries; "Casual Payroll Entries")
            {
                DataItemLink = "Request No." = field("No.");
                DataItemTableView = sorting("Request No.", "Employee No.", "Group Order", "Sub group Order");
                DataItemLinkReference = "Request Header";

                column(EmployeeNo; "Employee No.")
                {
                }
                column(EmployeeName; "Employee Name")
                {
                }
                column(GroupOrder; "Group Order")
                {
                }
                column(GroupText; "Group Text")
                {
                }

                column(RequestNo; "Request No.")
                {
                }
                column(SubgroupOrder; "Sub group Order")
                {
                }
                column(Amount; Amount)
                {
                }
                column(TransactionCode; "Transaction Code")
                {
                }
                column(TransactionName; TransactionName)
                {
                }
                column(NoDaysWorked; NoDaysWorked)
                {

                }
                column(Account_No; AccountNo)
                {
                }
                column(CreditAmount; CreditAmount)
                {
                }
                column(DebitAmount; DebitAmount)
                {
                }
                column(DebitTotals; DebitTotals)
                {
                }
                column(CreditTotals; CreditTotals)
                {
                }
                trigger OnAfterGetRecord()
                var
                begin
                    Clear(CreditAmount);
                    Clear(DebitAmount);
                    Clear(AccountNo);
                    Clear(TransactionName);

                    Rates.Reset();
                    Rates.SetRange("Transaction Code", "Transaction Code");
                    if Rates.FindFirst() then begin
                        AccountNo := Rates."Account No";
                    end;

                    AllowanceDed.Reset();
                    AllowanceDed.SetRange("Transaction Code", "Transaction Code");
                    if AllowanceDed.FindFirst() then
                        AccountNo := AllowanceDed."Account No.";

                    if "Transaction Code" = 'NPAY' then
                        AccountNo := 'R3250506';

                    if "Transaction Code" = 'PAYE' then
                        AccountNo := 'R3250500';

                    if ("Group Text" = 'TOT-DED') OR ("Group Text" = 'TAX CALCULATION') then
                        CurrReport.Skip();

                    if ("Group Order" = 1) then begin
                        if "Group Text" = 'GPAY' then
                            CurrReport.Skip();

                        DebitAmount := Amount;
                    end else if ("Group Order" = 3) OR ("Group Order" = 4) then begin

                        CreditAmount := Amount;
                    end;
                    DebitTotals += DebitAmount;
                    CreditTotals += CreditAmount;

                    if AccountNo = 'R2210809' then
                        TransactionName := 'Gross Commissioner Allowance (Airtime & Sitting)'
                    else
                        TransactionName := "Transaction Name";

                    if "Request Header"."Payroll Type" = "Request Header"."Payroll Type"::"Data Clerks" then begin
                        if "Transaction Code" = 'DAILY2K' then begin
                            if "Request Header"."Global Dimension 2 Code" = 'ADM' then
                                AccountNo := 'R2110202-CSS-ADM';
                            if "Request Header"."Global Dimension 2 Code" = 'ICT' then
                                AccountNo := 'R2110202-CSS-ICT';
                            if "Request Header"."Global Dimension 2 Code" = 'ECD' then
                                AccountNo := 'R2110202-ELD-ECD';
                        end;
                    end;

                    NoDaysWorked := 0;
                    RequestLines.Reset();
                    RequestLines.SetCurrentKey("No Days");
                    RequestLines.SetAscending("No Days", false);
                    RequestLines.SetRange("Request No", "Request Header"."No.");
                    RequestLines.SetRange("Employee No", "Employee No.");
                    if RequestLines.FindFirst() then
                        NoDaysWorked := RequestLines."No Days";
                end;
            }
            trigger OnAfterGetRecord()
            begin
                PeriodName := Format("Payroll Period", 0, '<Month Text>') + ' ' + Format(Date2DMY("Payroll Period", 3));
                if "Payroll Type" = "Payroll Type"::"Commissioner Payroll" then
                    Title := 'ETHICS & ANTI-CORRUPTION COMMISSION (PAYROLL)'
                else
                    if "Payroll Type" = "Payroll Type"::"Data Clerks" then
                        Title := 'ETHICS & ANTI-CORRUPTION DATA CLERKS (PAYROLL)'
                    else
                        Title := 'ETHICS & ANTI-CORRUPTION (PAYROLL)';
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {

            }
        }

    }
    trigger OnPreReport()
    begin
        //if PayrollPeriod = 0D then Error('Please Specify the payroll period');
        //PeriodName := Format(PayrollPeriod, 0, '<Month Text>') + ' ' + Format(Date2DMY(PayrollPeriod, 3));
        if CompanyInfo.get() then begin
            CompanyInfo.CalcFields(Picture);
            UserSetup.Get(UserId);
            FormatAddr.GetCompanyAddr(UserSetup."Sales Resp. Ctr. Filter", RespCenter, CompanyInfo, CompanyAddr);
        end;
    end;

    var
        Title: Text;
        TransactionName: Text;
        AllowanceDed: Record "Allowance Deduction Setup";
        DebitTotals, CreditTotals : Decimal;
        AccountNo: Code[20];
        Rates: Record "Per Diem Rates";
        DebitAmount, CreditAmount : Decimal;
        CompanyInfo: Record "Company Information";
        ResponsibilityCenter: Record "Responsibility Center";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
        PeriodName: Text[30];
        PayrollPeriod: Date;
        NoDaysWorked: Integer;
        RequestLines: Record "Request Lines";
}
