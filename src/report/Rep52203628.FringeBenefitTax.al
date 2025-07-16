report 52203628 "Fringe Benefit Tax"
{
    Caption = 'Fringe Benefit Tax';
    DefaultLayout = RDLC;
    RDLCLayout = './ssrs/FringeBenefitTax.rdl';
    UsageCategory = ReportsAndAnalysis;
    dataset
    {
        dataitem(PayrollPeriodTransaction; "Payroll Period Transaction")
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
            column(EmployeeCode; "Employee Code")
            {
            }
            Column(EmployeePIN;EmployeePIN)
            {

            }
            column(StaffName; "Staff Name")
            {
            }
            column(TransactionName; "Transaction Name")
            {
            }
            column(TransactionCode; "Transaction Code")
            {
            }
            column(InterestOnLoan;InterestOnLoan)
            {
            }
            column(InterestRate;InterestRate)
            {
            }
            column(PrescribedMarketInterest;PrescribedMarketInterest)
            {
            }
            column(FringeBenefit;FringeBenefit)
            {
            }
            column(Market_Rate;MarketRate)
            {

            }
            column(TaxOnFringeBenefit;TaxOnFringeBenefit)
            {
            }
            column(Amount; Amount)
            {
            }
            column(Balance;Balance)
            {

            }
            Column(PeriodName;PeriodName)
            {

            }
            column(PayrollPeriod;PayrollPeriod)
            {
            }
            trigger OnAfterGetRecord()
            begin
                MarketRate := 0;
                FringeBenefit := 0;
                TaxOnFringeBenefit := 0;
                InterestOnLoan := 0;
                PrescribedMarketInterest := 0;
                PayrollTransactionCode.Get("Transaction Code");
                InterestRate := PayrollTransactionCode."Interest Rate";
                InterestOnLoan :=  (InterestRate/100)*PayrollPeriodTransaction.Balance;

                PRPeriodTransactions.Reset();
                PRPeriodTransactions.SetRange("Employee Code", "Employee Code");
                PRPeriodTransactions.SetRange("Transaction Code", 'FRBEN');
                PRPeriodTransactions.SetRange("Payroll Period", "Payroll Period");
                PRPeriodTransactions.SetRange("Period Month", "Period Month");
                PRPeriodTransactions.SetRange("Period Year", "Period Year");
                if PRPeriodTransactions.FindFirst() then begin
                    MarketRate := PRPeriodTransactions."Market Rate";
                    if "Market Rate" <> 0 then begin
                        PrescribedMarketInterest := ("Market Rate" / 100) * PRPeriodTransactions.Balance;
                    end else begin
                        PrescribedMarketInterest := 0;
                    end;
                    FringeBenefit := PRPeriodTransactions.Amount;
                    TaxOnFringeBenefit := (30/100)* FringeBenefit;
                    EmployeePIN := '';
                    if Emp.Get("Employee Code") then
                    EmployeePIN :=  Emp."KRA Number";
                end;

            end;
            trigger OnPreDataItem()
            begin
                setrange("Transaction Code",'M002|M005');
                setrange("Payroll Period", PayrollPeriod);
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
                    ApplicationArea = all;
                }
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
    trigger OnInitReport()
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
        InterestRate: Decimal;
        FringeBenefit: Decimal;
        InterestOnLoan: Decimal;
        MarketRate: Decimal;
        PrescribedMarketInterest: Decimal;
        TaxOnFringeBenefit: Decimal;
        PayrollTransactionCode: Record "Payroll Transaction Code";
        PRPeriodTransactions: Record "Payroll Period Transaction";
        EmployeePIN:Code[20];
        Emp: Record Employee;
        PayrollPeriod: Date;
        PeriodName: Text;
        PayrollPeriods: Record "Payroll Periods";
}
