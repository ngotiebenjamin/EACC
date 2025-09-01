report 52203639 "New General Journal"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './ssrs/New General Journal.rdl';

    dataset
    {
        dataitem("Gen. Journal Line"; "Gen. Journal Line")
        {
            column(PeriodName; PeriodName)
            {
            }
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
            column(Account_No_; "Account No.")
            {
            }
            column(Debit_Amount; "Debit Amount")
            {
            }
            column(Credit_Amount; "Credit Amount")
            {
            }
            column(Description; Description)
            {
            }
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

        actions
        {
            area(processing)
            {
                action(LayoutName)
                {

                }
            }
        }
    }

    trigger OnPreReport()
    begin
        if PayrollPeriod = 0D then Error('Please Specify the payroll period');
        PeriodName := Format(PayrollPeriod, 0, '<Month Text>') + ' ' + Format(Date2DMY(PayrollPeriod, 3));

        if CompanyInfo.get() then begin
            CompanyInfo.CalcFields(Picture);
            UserSetup.Get(UserId);
            FormatAddr.GetCompanyAddr(UserSetup."Sales Resp. Ctr. Filter", RespCenter, CompanyInfo, CompanyAddr);
        end;
    end;

    trigger OnInitReport()
    begin
        PayrollPeriods.Reset();
        PayrollPeriods.SetCurrentKey("Start Date");
        PayrollPeriods.SetRange(Closed, false);
        if PayrollPeriods.FindFirst() then
            PayrollPeriod := PayrollPeriods."Start Date";
    end;

    var
        PeriodName: Text;
        PayrollPeriod: Date;
        PayrollPeriods: Record "Payroll Periods";
        RespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
        CompanyInfo: Record "Company Information";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
}