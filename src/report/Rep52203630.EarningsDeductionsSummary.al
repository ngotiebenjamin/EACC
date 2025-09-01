report 52203630 EarningsDeductionsSummary
{
    Caption = 'EarningsDeductions Summary';
    DefaultLayout = RDLC;
    RDLCLayout = './ssrs/EarningsDeductionsSummary.rdl';
    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "Type of Employee", "Global Dimension 2 Code";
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
            column(Global_Dimension_2_Code; "Global Dimension 2 Code")
            {

            }
            column(FullName; FullName)
            {
            }
            column(Grade; Grade)
            {

            }
            column(Step; Pointer)
            {
            }
            column(OtherEarnings; OtherEarnings)
            {

            }
            column(OtherDeductions; OtherDeductions)
            {
            }
            column(KRA_Number; "KRA Number")
            {
            }
            column(PeriodName; PeriodName)
            {
            }
            column(National_ID; "National ID")
            {
            }
            column(Pay_Period_Filter; "Pay Period Filter")
            {
            }
            column(SNo; SNo)
            {
            }
            column(TotalDeductions; TotalDeductions)
            {
            }
            column(Net_Pay; "Net Pay")
            {

            }
            column(Gross_Pay; "Gross Pay")
            {

            }
            column(GrossPayTotal; GrossPayTotal)
            {
            }
            column(OtherDeductionsTotal; OtherDeductionsTotal)
            {
            }
            column(OtherEarningsTotal; OtherEarningsTotal)
            {
            }
            column(TotalDeductionsTotal; TotalDeductionsTotal)
            {
            }
            column(NetPayTotal; NetPayTotal)
            {
            }
            dataitem(Earnings; "Payroll Period Transaction")
            {
                DataItemLink = "Employee Code" = field("No."), "Payroll Period" = field("Pay Period Filter");
                DataItemTableView = sorting("Payroll Period", "Group Order", "Sub Group Order") where("Transaction Type" = const(Income), "Show in Summary" = const(true));
                DataItemLinkReference = Employee;
                column(Earning_Transaction_Code; "Transaction Code")
                {
                }
                column(Earnin_TransactionName; "Transaction Name")
                {
                }
                column(Earning_Amount; "Amount")
                {
                }
                trigger OnAfterGetRecord()
                begin
                    if (Earnings."Transaction Code" <> 'BPAY') THEN
                        if not PayrollTransaction.Get(Earnings."Transaction Code") then
                            CurrReport.Skip();
                end;
            }
            dataitem(Deductions; "Payroll Period Transaction")
            {
                DataItemLink = "Employee Code" = field("No."), "Payroll Period" = field("Pay Period Filter");
                DataItemTableView = sorting("Payroll Period", "Group Order", "Sub Group Order") where("Transaction Type" = const(Deduction), "Show in Summary" = const(true));
                DataItemLinkReference = Employee;
                column(Deduction_Transaction_Code; "Transaction Code")
                {
                }
                column(Deduction_TransactionName; "Transaction Name")
                {
                }
                column(Deduction_Amount; "Amount")
                {
                }
                trigger OnAfterGetRecord()
                begin
                    if not PayrollTransaction.Get("Transaction Code") then
                        CurrReport.Skip();
                end;
            }
            trigger OnAfterGetRecord()
            begin
                CalcFields("Basic Pay", "Gross Pay", "Net Pay");
                if "Net Pay" <= 0 then
                    CurrReport.Skip();
                SNo += 1;
                OtherEarnings := 0;
                OtherDeductions := 0;
                TotalDeductions := 0;
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                PayrollPeriodTransaction.SetRange("Payroll Period", PayrollPeriod);
                PayrollPeriodTransaction.SetRange("Transaction Type", PayrollPeriodTransaction."Transaction Type"::Income);
                PayrollPeriodTransaction.SetRange("Show in Summary", false);
                if PayrollPeriodTransaction.FindSet() then begin
                    repeat
                        if PayrollPeriodTransaction."Transaction Code" <> 'GPAY' then
                            if PayrollPeriodTransaction."Transaction Code" <> 'NPAY' then
                                if PayrollTransaction.Get(PayrollPeriodTransaction."Transaction Code") then
                                    OtherEarnings += PayrollPeriodTransaction.Amount;
                    until PayrollPeriodTransaction.Next() = 0;
                end;
                PayrollPeriodTransactionB.Reset();
                PayrollPeriodTransactionB.SetRange("Employee Code", Employee."No.");
                PayrollPeriodTransactionB.SetRange("Payroll Period", PayrollPeriod);
                PayrollPeriodTransactionB.SetRange("Transaction Type", PayrollPeriodTransactionB."Transaction Type"::Deduction);
                PayrollPeriodTransactionB.SetRange("Show in Summary", false);
                if PayrollPeriodTransactionB.FindSet() then begin
                    repeat
                        if PayrollTransaction.Get(PayrollPeriodTransactionB."Transaction Code") then
                            OtherDeductions += PayrollPeriodTransactionB.Amount;
                    until PayrollPeriodTransactionB.Next() = 0;
                end;
                if PayrollPeriodTransactionB.Get("No.", 'TOT-DED', Date2DMY(PayrollPeriod, 2), Date2DMY(PayrollPeriod, 3), '', '') then begin
                    TotalDeductions := PayrollPeriodTransactionB.Amount;
                end else begin
                    TotalDeductions := 0;
                end;

            end;

            trigger OnPreDataItem()
            begin
                OtherEarningsTotal := 0;
                OtherDeductionsTotal := 0;
                TotalDeductionsTotal := 0;
                NetPayTotal := 0;
                GrossPayTotal := 0;
                SetRange("Pay Period Filter", PayrollPeriod);
                // Setfilter("Type of Employee", '=%1|%2', Employee."Type of Employee"::Permanent, Employee."Type of Employee"::Contract);
                Emp.Reset();
                Emp.CopyFilters(Employee);
                Emp.SetRange("Pay Period Filter", PayrollPeriod);
                if Emp.FindSet() then begin
                    repeat
                        Emp.CalcFields("Net Pay");
                        NetPayTotal += Emp."Net Pay";
                        PayrollPeriodTransaction1.Reset();
                        PayrollPeriodTransaction1.SetRange("Payroll Period", PayrollPeriod);
                        PayrollPeriodTransaction1.SetRange("Transaction Type", PayrollPeriodTransaction1."Transaction Type"::Income);
                        PayrollPeriodTransaction1.SetRange("Show in Summary", false);
                        PayrollPeriodTransaction1.SetRange("Employee Code", Emp."No.");
                        if PayrollPeriodTransaction1.FindSet() then begin
                            repeat
                                if PayrollPeriodTransaction1."Transaction Code" <> 'GPAY' then
                                    if PayrollPeriodTransaction1."Transaction Code" <> 'NPAY' then
                                        if PayrollTransaction.Get(PayrollPeriodTransaction1."Transaction Code") then
                                            OtherEarningsTotal += PayrollPeriodTransaction1.Amount;
                            until PayrollPeriodTransaction1.Next() = 0;
                        end;
                        PayrollPeriodTransaction2.Reset();
                        PayrollPeriodTransaction2.SetRange("Payroll Period", PayrollPeriod);
                        PayrollPeriodTransaction2.SetRange("Transaction Type", PayrollPeriodTransaction2."Transaction Type"::Deduction);
                        PayrollPeriodTransaction2.SetRange("Show in Summary", false);
                        PayrollPeriodTransaction2.SetRange("Employee Code", Emp."No.");
                        if PayrollPeriodTransaction2.FindSet() then begin
                            repeat
                                if PayrollTransaction.Get(PayrollPeriodTransaction2."Transaction Code") then
                                    OtherDeductionsTotal += PayrollPeriodTransaction2.Amount;
                            until PayrollPeriodTransaction2.Next() = 0;
                        end;
                        PayrollPeriodTransaction3.Reset();
                        PayrollPeriodTransaction3.SetRange("Payroll Period", PayrollPeriod);
                        PayrollPeriodTransaction3.SetRange("Employee Code", Emp."No.");
                        PayrollPeriodTransaction3.SetRange("Transaction Code", 'TOT-DED');
                        if PayrollPeriodTransaction3.FindSet() then begin
                            repeat
                                TotalDeductionsTotal += PayrollPeriodTransaction3.Amount;
                            until PayrollPeriodTransaction3.Next() = 0;
                        end;
                        PayrollPeriodTransaction4.Reset();
                        PayrollPeriodTransaction4.SetRange("Payroll Period", PayrollPeriod);
                        PayrollPeriodTransaction4.SetRange("Employee Code", Emp."No.");
                        PayrollPeriodTransaction4.SetRange("Transaction Code", 'GPAY');
                        if PayrollPeriodTransaction4.FindSet() then begin
                            repeat
                                GrossPayTotal += PayrollPeriodTransaction4.Amount;
                            until PayrollPeriodTransaction4.Next() = 0;
                        end;
                    until Emp.Next() = 0;
                end;
                if NetPayTotal = 0 then
                    CurrReport.Skip();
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
                    TableRelation = "Payroll Periods"."Start Date";
                    ApplicationArea = All;
                    Caption = 'Payroll Period';
                    ToolTip = 'Specifies the payroll period for which the report is generated.';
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
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollPeriodTransactionB: Record "Payroll Period Transaction";
        PayrollPeriodTransaction1: Record "Payroll Period Transaction";
        PayrollPeriodTransaction2: Record "Payroll Period Transaction";
        PayrollPeriodTransaction3: Record "Payroll Period Transaction";
        PayrollPeriodTransaction4: Record "Payroll Period Transaction";
        PayrollTransaction: Record "Payroll Transaction Code";
        PeriodName: Text;
        PayrollPeriod: Date;
        OtherEarnings: Decimal;
        OtherDeductions: Decimal;
        TotalDeductions: Decimal;
        OtherEarningsTotal: Decimal;
        OtherDeductionsTotal: Decimal;
        TotalDeductionsTotal: Decimal;
        NetPayTotal: Decimal;
        GrossPayTotal: Decimal;
        SNo: Integer;
        Emp: Record Employee;

    procedure InitPeriod(var Payperiod: Date)
    begin
        PayrollPeriod := Payperiod;
    end;
}

