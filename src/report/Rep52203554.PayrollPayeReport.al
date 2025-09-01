report 52203554 "Payroll Paye Report"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Payroll Paye Report.rdlc';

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
            column(KRANumber_Employee; Employee."KRA Number")
            {
            }
            column(NationalID_Employee; Employee."National ID")
            {
            }
            column(EmployeeName; Employee.FullName)
            {
            }
            column(SNo; SNo)
            {
            }
            column(Pension; Pension)
            {
            }
            column(Paye; Paye)
            {
            }
            column(TotalAllowances; TotalAllowances)
            {
            }
            column(BasicPay; BasicPay)
            {
            }
            column(PayrollPeriod; PayrollPeriod)
            {
            }
            column(TaxablePay; TaxablePay)
            {
            }
            column(No_EmployeesHR; Employee."No.")
            {
            }
            column(PeriodName; PeriodName)
            {
            }
            column(NetPay; NetPay)
            {
            }

            trigger OnAfterGetRecord()
            begin
                if not IncludeInactiveEmployees then
                    Employee.SetFilter("Employee Status", '=%1|=%2', Employee."Employee Status"::Active, Employee."Employee Status"::OnLeave);
                SNo += 1;
                EmpName := "First Name" + ' ' + "Middle Name" + ' ' + "Last Name";
                BasicPay := 0;
                TotalAllowances := 0;
                Paye := 0;
                Pension := 0;
                TaxablePay := 0;
                NetPay := 0;
                PrPeriodTrans.Reset();
                PrPeriodTrans.SetRange("Employee Code", Employee."No.");
                PrPeriodTrans.SetRange("Payroll Period", PayrollPeriod);
                if PrPeriodTrans.FindSet then
                    repeat
                        if PrPeriodTrans."Transaction Code" = 'GPAY' then BasicPay := PrPeriodTrans.Amount;
                        if PrPeriodTrans."Transaction Code" = 'SS083' then Paye := PrPeriodTrans.Amount;
                        if PrPeriodTrans."Transaction Code" = 'TXBP' then TaxablePay := PrPeriodTrans.Amount;
                        if PrPeriodTrans."Transaction Code" = 'PENS' then Pension := PrPeriodTrans.Amount;
                        if PrPeriodTrans."Group Text" = 'ALLOWANCE' then TotalAllowances += PrPeriodTrans.Amount;
                        if PrPeriodTrans."Transaction Code" = 'NPAY' then NetPay := PrPeriodTrans.Amount;
                    until PrPeriodTrans.Next = 0;


                if Paye = 0 then
                    CurrReport.Skip;
            end;

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
                if PayrollPeriod = 0D then
                    Error('You must specify the payroll period');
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
                    ApplicationArea = all;
                }
                field("Include Inactive Employees"; IncludeInactiveEmployees)
                {
                    ApplicationArea = all;
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        CompanyInfo.Get;
        if PayrollPeriod = 0D then Error('Please Specify the payroll period');
    end;

    var
        CompanyInfo: Record "Company Information";
        EmpName: Text;
        HrEmp: Record Employee;
        SNo: Integer;
        BasicPay: Decimal;
        TotalAllowances: Decimal;
        Paye: Decimal;
        PayrollPeriod: Date;
        Pension: Decimal;
        PrPeriodTrans: Record "Payroll Period Transaction";
        TaxablePay: Decimal;
        CompanyInformation: Record "Company Information";
        PeriodName: Text;
        PayrollPeriods: Record "Payroll Periods";
        NetPay: Decimal;
        IncludeInactiveEmployees: Boolean;
}

