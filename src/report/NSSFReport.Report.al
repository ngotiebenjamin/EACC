report 52203529 "NSSF Report"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/NSSF Report.rdl';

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
            column(KRANumber_Employee; Employee."KRA Number")
            {
            }
            column(NationalID_Employee; Employee."National ID")
            {
            }
            column(EmpName; FullName())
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
            column(NSSFNumber_Employee; Employee."NSSF Number")
            {
            }
            column(VoluntaryAmount; VoluntaryAmount)
            {
            }
            column(Gross_Pay;"Gross Pay")
            {
        
            }
            dataitem("Payroll Period Transaction"; "Payroll Period Transaction")
            {
                DataItemLinkReference = Employee;
                DataItemTableView = sorting("Employee Code", "Payroll Period", "Transaction Code");
                DataItemLink = "Employee Code" = field("No."), "Payroll Period" = field("Pay Period Filter");
                column(Transaction_Code; "Transaction Code")
                {
                }
                column(Transaction_Name; "Transaction Name")
                {

                }
                column(Amount; Amount)
                {
                }
                trigger OnAfterGetRecord()
                begin
                    PayrollTransactionCode.Reset();
                    PayrollTransactionCode.SetRange("Transaction Code", "Transaction Code");
                    PayrollTransactionCode.SetRange(Statutory,true);
                    PayrollTransactionCode.SetRange("coop parameters", PayrollTransactionCode."coop parameters"::"NSSF");
                    if not PayrollTransactionCode.FindFirst() then
                        CurrReport.Skip();
                end;

                trigger OnPreDataItem()
                begin

                end;
            }
            dataitem("Payroll Employer Transaction";"Payroll Employer Transaction")
            {
                DataItemLinkReference = Employee;
                DataItemTableView = sorting("Employee Code", "Payroll Period", "Transaction Code");
                DataItemLink = "Employee Code" = field("No."), "Payroll Period" = field("Pay Period Filter");
                column(Transaction_CodeEmployer; "Transaction Code")
                {
                }
                column(Transaction_NameEmployer; "Transaction Name")
                {
                }
                column(AmountEmployer; Amount)
                {
                }
                trigger OnAfterGetRecord()
                begin
                    PayrollTransactionCode.Reset();
                    PayrollTransactionCode.SetRange("Transaction Code", "Payroll Employer Transaction"."Transaction Code");
                    PayrollTransactionCode.SetRange(Statutory,true);
                    PayrollTransactionCode.SetRange("coop parameters", PayrollTransactionCode."coop parameters"::"NSSF");
                    if not PayrollTransactionCode.FindFirst() then
                        CurrReport.Skip();
                end;

                trigger OnPreDataItem()
                begin

                end;
            }

            trigger OnAfterGetRecord()
            begin
                EmpName := "First Name" + ' ' + "Middle Name" + ' ' + "Last Name";
                BasicPay := 0;
                TotalAllowances := 0;
                Paye := 0;
                Pension := 0;
                TaxablePay := 0;
                NetPay := 0;
                NSSFEmployeeAmount := 0;
                NSSFEmployerAmount := 0;

                VoluntaryAmount := 0;
                PayrollTransactionCode.Reset();
                PayrollTransactionCode.SetRange("coop parameters", PayrollTransactionCode."coop parameters"::"NSSF");
                if PayrollTransactionCode.FindSet() then begin
                    repeat
                        PrPeriodTrans.Reset();
                        PrPeriodTrans.SetRange("Employee Code", Employee."No.");
                        PrPeriodTrans.SetRange("Payroll Period", PayrollPeriod);
                        PrPeriodTrans.SetRange("Transaction Code", PayrollTransactionCode."Transaction Code");
                        if PrPeriodTrans.FindFirst() then begin
                            if PayrollTransactionCode.Statutory then
                                NSSFEmployeeAmount += PrPeriodTrans.Amount
                            else
                                VoluntaryAmount += PrPeriodTrans.Amount;
                        end;
                        if PayrollEmployerTransaction.Get(Employee."No.", PayrollTransactionCode."Transaction Code", PayrollPeriod) then begin
                            if PayrollTransactionCode.Statutory then
                                NSSFEmployerAmount += PayrollEmployerTransaction.Amount;
                        end;
                    until PayrollTransactionCode.Next() = 0;
                end;
                CalcFields("Gross Pay","Net Pay");
                if NSSFEmployeeAmount = 0 then
                    CurrReport.Skip;
                 SNo += 1;
            end;

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
                if PayrollPeriod = 0D then
                    Error('You must specify the payroll period');
                SetRange("Pay Period Filter", PayrollPeriod);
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
        PeriodName :=Format(PayrollPeriod, 0, '<Month Text>') + ' ' + Format(Date2DMY(PayrollPeriod, 3)); ;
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
        PayrollEmployerTransaction: Record "Payroll Employer Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        VoluntaryAmount: Decimal;
           ResponsibilityCenter: Record "Responsibility Center";
        CompanyInfo: Record "Company Information";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
  
}

