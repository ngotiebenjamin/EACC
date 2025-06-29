report 52203620 "Gratuity Contribution"
{
    Caption = 'Gratuity Contribution';
    DefaultLayout = RDLC;
    RDLCLayout = './ssrs/GratuityContribution.rdl';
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
            column(PeriodName;PeriodName)
            {
            }
            column(No; "No.")
            {
            }
            column(FullName;FullName)
            {
            }
            column(KRANumber; "KRA Number")
            {
            }
            column(NationalID; "National ID")
            {
            }
            column(Designation; Designation)
            {
            }
            column(BasicPay; "Basic Pay")
            {
            }
            column(DontPayGratuity; "Dont Pay Gratuity")
            {
            }
            column(PayrollGrade; "Payroll Grade")
            {
            }
            column(GratuityContribution; GratuityContribution)
            {
            }
            trigger OnAfterGetRecord()
            begin
                GratuityContribution := 0;
                CalcFields("Basic Pay","Gross Pay");
                GratuityContribution := Employee."Basic Pay" * 0.31;
                if "Basic Pay" = 0 then
                    CurrReport.Skip();
            end;
            trigger OnPreDataItem()
            begin
                SetRange("Pay Period Filter", PayrollPeriod);
                SetFilter("Type of Employee",'%1|%2', "Type of Employee"::Contract,"Type of Employee"::Seconded);
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                 field(PayrollPeriod; PayrollPeriod)
                {
                    Caption = 'Payroll Period';
                    TableRelation = "Payroll Periods";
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
                PayrollPeriod:= PayrollPeriods."Start Date";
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
        GratuityContribution:Decimal;
}
