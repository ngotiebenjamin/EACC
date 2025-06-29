report 52203490 "Gratuity Report"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Gratuity Report.rdl';

    dataset
    {
        dataitem(Employee; Employee)
        {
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
            column(KRANumber_Employee; Employee."KRA Number")
            {
            }
            column(NationalID_Employee; Employee."National ID")
            {
            }
            column(EmpName; EmpName)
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
            column(EmployeeAmount; NSSFEmployeeAmount)
            {
            }
            column(EmployerAmount; NSSFEmployerAmount)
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
                NSSFEmployeeAmount := 0;
                NSSFEmployerAmount := 0;
                PrPeriodTrans.Reset();
                PrPeriodTrans.SetRange("Employee Code", Employee."No.");
                PrPeriodTrans.SetRange("Payroll Period", PayrollPeriod);
                if PrPeriodTrans.FindSet then
                    repeat
                        if PrPeriodTrans."Transaction Code" = 'BPAY' then BasicPay := PrPeriodTrans.Amount;
                        if PayrollTransactionCode.Get(PrPeriodTrans."Transaction Code") then begin
                            if PayrollTransactionCode."Special Transactions" in [PayrollTransactionCode."Special Transactions"::Gratuity] then begin
                                NSSFEmployeeAmount := PrPeriodTrans.Amount;
                            end;
                        end;
                    until PrPeriodTrans.Next = 0;

                if NSSFEmployeeAmount = 0 then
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
                }
                field("Include Inactive Employees"; IncludeInactiveEmployees)
                {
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
        NSSFEmployeeAmount: Decimal;
        NSSFEmployerAmount: Decimal;
        IncludeInactiveEmployees: Boolean;
        PayrollTransactionCode: Record "Payroll Transaction Code";
}

