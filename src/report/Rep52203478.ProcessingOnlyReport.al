report 52203478 "Processing Only Report"
{
    ApplicationArea = All;
    Caption = 'Processing Only Report';
     UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    
    dataset
    {
       
        dataitem(Employee;Employee)
        {
            trigger OnAfterGetRecord()
            begin
                GrossPay := 0;
                TotalDeductions := 0;
                NetPay := 0;
                NonCashBenefit := 0;
       
                payrollPeriodTransaction.Reset();
                payrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                payrollPeriodTransaction.SetRange("Payroll Period", PayPeriod);
                if PayrollPeriodTransaction.FindSet() then begin
                    repeat
                    if PayrollTransactionCode.Get(PayrollPeriodTransaction."Transaction Code") then begin
                        if PayrollTransactionCode."Transaction Type" = PayrollTransactionCode."Transaction Type"::Income then begin
                            if PayrollTransactionCode."Non-Cash Benefit" then begin
                                NonCashBenefit += PayrollPeriodTransaction.Amount;
                            end else begin
                                GrossPay += PayrollPeriodTransaction.Amount;
                            end;
                        end;
                        if PayrollTransactionCode."Transaction Type" = PayrollTransactionCode."Transaction Type"::Deduction then begin
                            TotalDeductions += PayrollPeriodTransaction.Amount;
                        end;
                    end;
                    if PayrollPeriodTransaction."Transaction Code" = 'BPAY' then
                        GrossPay += PayrollPeriodTransaction.Amount;
                    if PayrollPeriodTransaction."Transaction Code" = 'NPAY' then
                        NetPay += PayrollPeriodTransaction.Amount;
                    until PayrollPeriodTransaction.Next() = 0;
                    end;
                    Agg :=0;
                    npay := 0;
                    npay := (GrossPay) - (TotalDeductions );
                    Agg := NetPay- npay;
                    if Agg <> 0 then begin
                        TransactionCount += 1;
                        Result += Employee."No." + ' ' + Employee.FullName() + ' Agg: ' + Format(Agg) + '\n';
                    end;
                end;
                trigger OnPreDataItem()
                begin
                    PayPeriod := DMY2Date(01,07,2025);
                    setrange("Pay Period Filter", PayPeriod);
                end;
        }
        
    }
    
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
    var
    Result: Text;
    Payperiod: Date;
    PayrollPeriodTransaction: Record "Payroll Period Transaction";
   ParentTransaction: Record "Payroll Parent Transaction";
    TransactionSum: Decimal;
    TransactionCount: Integer;
    Agg: Decimal;
    PayrollTransactionCode: Record "Payroll Transaction Code";
    GrossPay: Decimal;
    TotalDeductions: Decimal;
    NetPay: Decimal;
    NonCashBenefit: Decimal;
    npay: Decimal;
   
    trigger OnPostReport()
    var
    begin
    
      
        Message(Result);

    end;

    
 
}
