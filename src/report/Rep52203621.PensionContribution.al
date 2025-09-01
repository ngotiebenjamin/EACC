report 52203621 "Pension Contribution"
{
    Caption = 'Pension Contribution';
    DefaultLayout = RDLC;
    RDLCLayout = './ssrs/PensionContribution.rdl';
    dataset
    {
        dataitem(Employee; Employee)
        {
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
            column(No; "No.")
            {
            }
            column(FullName; FullName)
            {
            }

            column(PeriodName; PeriodName)
            {

            }
            column(NSSFNumber; "NSSF Number")
            {
            }
            column(KRANumber; "KRA Number")
            {
            }
            column(NationalID; "National ID")
            {
            }
            column(BasicPay; "Basic Pay")
            {
            }
            column(GrossPay; "Gross Pay")
            {
            }
            column(NetPay; "Net Pay")
            {
            }
            column(PensionEMployee; PensionEMployee)
            {
            }
            column(PensionEmployer; PensionEmployer)
            {
            }
            trigger OnAfterGetRecord()
            begin
                CalcFields("Basic Pay", "Gross Pay", "Net Pay");
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Payroll Period", PayrollPeriod);
                PayrollPeriodTransaction.SetRange("Employee Code", "No.");
                PayrollPeriodTransaction.SetRange("Transaction Code", 'SS085');
                if PayrollPeriodTransaction.FindFirst() then begin
                    PensionEMployee := PayrollPeriodTransaction.Amount;
                end else
                    PensionEMployee := 0;
                PayrollEmployerTransaction.Reset();
                PayrollEmployerTransaction.SetRange("Payroll Period", PayrollPeriod);
                PayrollEmployerTransaction.SetRange("Employee Code", "No.");
                PayrollEmployerTransaction.SetFilter("Transaction Code", '%1|%2', 'SS085', 'SS122');
                if PayrollEmployerTransaction.FindFirst() then begin
                    PensionEmployer := PayrollEmployerTransaction.Amount;
                end else
                    PensionEmployer := 0;
                if PensionEMployee + PensionEmployer = 0 then
                    CurrReport.Skip();
            end;

            trigger OnPreDataItem()
            begin
                SetRange("Pay Period Filter", PayrollPeriod);
                SetRange("Type of Employee", Employee."Type of Employee"::Permanent);
            end;
        }
    }
    requestpage
    {

        layout
        {
            area(content)
            {
                field(PayrollPeriod; PayrollPeriod)
                {
                    Caption = 'Payroll Period';
                    TableRelation = "Payroll Periods";
                    ApplicationArea = All;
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
    var
        PayrollPeriods: Record "Payroll Periods";
    begin
        PayrollPeriods.Reset();
        PayrollPeriods.SetCurrentKey("Start Date");
        PayrollPeriods.SetRange(Closed, false);
        if PayrollPeriods.FindFirst() then
            PayrollPeriod := PayrollPeriods."Start Date";
    end;

    var
        CompanyInfo: Record "Company Information";
        ResponsibilityCenter: Record "Responsibility Center";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
        PayrollPeriod: Date;
        PeriodName: Text[30];
        PensionEMployee: Decimal;
        PensionEmployer: Decimal;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollEmployerTransaction: Record "Payroll Employer Transaction";
}
