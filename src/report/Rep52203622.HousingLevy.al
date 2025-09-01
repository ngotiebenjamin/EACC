report 52203622 "Housing Levy"
{
    Caption = 'Housing Levy';
    DefaultLayout = RDLC;
    RDLCLayout = './ssrs/HousingLevy.rdl';
    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "Type of Employee";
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
            column(HousingLevyEMployee; HousingLevyEMployee)
            {
            }
            column(HousingLevyEmployer; HousingLevyEmployer)
            {
            }
            trigger OnAfterGetRecord()
            begin
                CalcFields("Basic Pay", "Gross Pay", "Net Pay");
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Payroll Period", PayrollPeriod);
                PayrollPeriodTransaction.SetRange("Employee Code", "No.");
                PayrollPeriodTransaction.SetRange("Transaction Code", 'SS144');
                if PayrollPeriodTransaction.FindFirst() then begin
                    HousingLevyEMployee := PayrollPeriodTransaction.Amount;
                end else
                    HousingLevyEMployee := 0;
                PayrollEmployerTransaction.Reset();
                PayrollEmployerTransaction.SetRange("Payroll Period", PayrollPeriod);
                PayrollEmployerTransaction.SetRange("Employee Code", "No.");
                PayrollEmployerTransaction.SetFilter("Transaction Code", '%1|%2', 'SS144', 'SS145');
                if PayrollEmployerTransaction.FindFirst() then begin
                    HousingLevyEmployer := PayrollEmployerTransaction.Amount;
                end else
                    HousingLevyEmployer := 0;
                if HousingLevyEMployee + HousingLevyEmployer = 0 then
                    CurrReport.Skip();
            end;

            trigger OnPreDataItem()
            begin
                SetRange("Pay Period Filter", PayrollPeriod);
                // SetRange("Type of Employee", Employee."Type of Employee"::Permanent);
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
        HousingLevyEMployee: Decimal;
        HousingLevyEmployer: Decimal;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollEmployerTransaction: Record "Payroll Employer Transaction";
}
