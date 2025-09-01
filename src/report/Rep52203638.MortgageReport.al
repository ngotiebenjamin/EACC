report 52203638 "Mortgage Report"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Mortgage Report.rdl';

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
            column(First_Name; "First Name")
            {
            }
            column(Middle_Name; "Middle Name")
            {
            }
            column(OtherNames; "Middle Name" + ' ' + "Last Name")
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
            column(RateonInterest; RateonInterest)
            {
            }
            column(Prescribedrate; Prescribedrate)
            {
            }
            column(FringeBenefitRate; FringeBenefitRate)
            {
            }
            column(TotalAllowances; TotalAllowances)
            {
            }
            column(BasicPay; "Basic Pay")
            {
            }

            column(Employment_Date; EmpDate)
            {

            }
            column(Birth_Date; "Birth Date")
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
            column(NSSF_No; "NSSF Number")
            {
            }
            column(EmployeeAmount; NSSFEmployeeAmount)
            {
            }
            column(EmployerAmount; NSSFEmployerAmount)
            {
            }
            column(VoluntaryPension; VoluntaryPension)
            {
            }
            dataitem("Payroll Transaction Code"; "Payroll Transaction Code")
            {
                DataItemTableView = where("Special Transactions" = const(Mortgage));
                column(LoanAccountNo; LoanAccountNo)
                {
                }
                column(LoanAmount; LoanAmount)
                {
                }
                column(LoanBalance; LoanBalance)
                {
                }
                trigger OnAfterGetRecord()
                begin
                    Clear(LoanAccountNo);
                    Clear(LoanAmount);
                    Clear(LoanBalance);
                    PayrollPeriodTransaction.Reset();
                    PayrollPeriodTransaction.SetRange("Transaction Code", "Transaction Code");
                    PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                    PayrollPeriodTransaction.SetRange("Payroll Period", PayrollPeriod);
                    if PayrollPeriodTransaction.FindFirst() then begin
                        LoanAccountNo := PayrollPeriodTransaction."Loan Number";
                        LoanAmount := PayrollPeriodTransaction.Amount;
                        LoanBalance := PayrollPeriodTransaction.Balance;
                    end else
                        CurrReport.Skip();
                end;
            }

            trigger OnAfterGetRecord()
            begin
                if not IncludeInactiveEmployees then
                    Employee.SetFilter("Employee Status", '=%1|=%2', Employee."Employee Status"::Active, Employee."Employee Status"::OnLeave);
                SNo += 1;
                EmpName := FullName();
                EmpDate := Employee."Employment Date";
                Emp.Reset();
                Emp.SetCurrentKey("Employment Date");
                Emp.SetRange("National ID", Employee."National ID");
                if Emp.FindFirst() then
                    EmpDate := Emp."Employment Date";
                CalcFields("Basic Pay", "Net Pay", "Gross Pay");
                TotalAllowances := 0;
                Paye := 0;
                Pension := 0;
                TaxablePay := 0;
                NetPay := 0;
                NSSFEmployeeAmount := 0;
                NSSFEmployerAmount := 0;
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

                if NSSFEmployeeAmount = 0 then
                    CurrReport.Skip;
            end;

            trigger OnPreDataItem()
            begin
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
                field("Include Inactive Employees"; IncludeInactiveEmployees)
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        MortgageSetup.SetRange(Active, true);
        if MortgageSetup.FindFirst() then begin
            RateonInterest := MortgageSetup."Rate of Loan Interest %";
            Prescribedrate := MortgageSetup."Prescribed Market Int. Rate %";
            FringeBenefitRate := MortgageSetup."Fringe Benefit Tax %";
        end;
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
        RateonInterest: Decimal;
        Prescribedrate: Decimal;
        FringeBenefitRate: Decimal;
        MortgageSetup: Record "Mortgage Relief Setup";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollEmployeeTransactions: Record "Payroll Employee Transaction";
        LoanAccountNo: Text[30];
        LoanAmount: Decimal;
        LoanBalance: Decimal;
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
        NSSFEmployeeAmount: Decimal;
        NSSFEmployerAmount: Decimal;
        PayrollEmployerTransaction: Record "Payroll Employer Transaction";
        VoluntaryPension: Decimal;
        IncludeInactiveEmployees: Boolean;
        PayrollTransactionCode: Record "Payroll Transaction Code";
        VoluntaryAmount: Decimal;
        EmpDate: Date;
        Emp: Record Employee;
        ResponsibilityCenter: Record "Responsibility Center";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";

}

