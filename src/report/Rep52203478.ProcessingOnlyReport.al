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
        // dataitem("Payroll Period Transaction";"Payroll Period Transaction")
        // {
        //     trigger OnAfterGetRecord()
        //     begin
        //         if PayrollTransactionCode.Get("Transaction Code") then begin
        //             if PayrollTransactionCode."Transaction Type" = PayrollTransactionCode."Transaction Type"::Income then begin
        //                 ParentTransaction.Reset();
        //                 ParentTransaction.SetRange("Transaction Code", PayrollTransactionCode."Parent Transaction Code");
        //                 if ParentTransaction.FindFirst() then begin
        //                     if ParentTransaction."Transaction Type" <> PayrollTransactionCode."Transaction Type"::Income then begin
        //                         TransactionCount += 1;
        //                         TransactionSum+= Amount;
        //                         Result += ' ' + PayrollTransactionCode."Transaction Code";
        //                     end;
        //                 end;
        //             end;
        //             if PayrollTransactionCode."Transaction Type" = PayrollTransactionCode."Transaction Type"::Deduction then begin
        //                 ParentTransaction.Reset();
        //                 ParentTransaction.SetRange("Transaction Code", PayrollTransactionCode."Parent Transaction Code");
        //                 if ParentTransaction.FindFirst() then begin
        //                     if ParentTransaction."Transaction Type" <> PayrollTransactionCode."Transaction Type"::Deduction then begin
        //                         TransactionCount += 1;
        //                         TransactionSum+= Amount;
        //                         Result += ' ' + PayrollTransactionCode."Transaction Code";
        //                     end;
        //                 end;
        //             end;
                       
                 
        //         end;
               
        //     end;
        //     trigger OnPreDataItem()
        //     begin
        //         GrossPay := 0;
        //         TotalDeductions := 0;
        //         NetPay := 0;
        //         NonCashBenefit := 0;
        //         Result := '';
        //         TransactionCount := 0;

        //         PayPeriod := DMY2Date(01,07,2025);
        //         setrange("Payroll Period", PayPeriod);
        //     end;
        // }
        // dataitem("Payroll Period Transaction";"Payroll Period Transaction")
        // {
        //     trigger OnAfterGetRecord()
        //     begin
        //         if "Transaction Code" = 'GPAY' THEN
        //             GrossPay += Amount;
        //         if "Transaction Code" = 'TOT-DED' THEN
        //             TotalDeductions += Amount;
        //         if "Transaction Code" = 'NPAY' THEN
        //             NetPay += Amount;
        //         if PayrollTransactionCode.Get("Transaction Code") then
        //         if PayrollTransactionCode."Non-Cash Benefit" then
        //             NonCashBenefit += Amount;

        //     end;
        //     trigger OnPreDataItem()
        //     begin
        //         NonCashBenefit := 0;
        //         Result := '';
        //         TransactionCount := 0;
        //         Agg := 0;
        //         TotalDeductions := 0;
        //         GrossPay := 0;
        //         NetPay := 0;
        //         Payperiod := DMY2Date(01,07,2025);
        //         SETRANGE("Payroll Period", Payperiod);
        //     end;
        // }
        // dataitem(ParentTransaction; "Payroll Parent Transaction")
        // {
        //     DataItemTableView = sorting("Transaction Code");
        //     trigger OnAfterGetRecord()
        //     begin
        //         TransactionSum := 0;
        //         PayrollTransactionCode.Reset();
        //         PayrollTransactionCode.SetRange("Parent Transaction Code", ParentTransaction."Transaction Code");
        //         if PayrollTransactionCode.FindSet() then begin
        //             repeat
                        
        //                 Payperiod := DMY2Date(01,07,2025);
        //                 PayrollPeriodTransaction.Reset();
        //                 PayrollPeriodTransaction.SetRange("Transaction Code", PayrollTransactionCode."Transaction Code");
        //                 PayrollPeriodTransaction.SetRange("Payroll Period", Payperiod);
        //                 if PayrollPeriodTransaction.FindSet() then begin
        //                     repeat
        //                         TransactionSum += PayrollPeriodTransaction.Amount;
        //                         if PayrollTransactionCode."Transaction Type" = PayrollTransactionCode."Transaction Type"::Income then
        //                             Agg += PayrollPeriodTransaction.Amount
        //                         else
        //                             Agg -= PayrollPeriodTransaction.Amount;
        //                         Agg += PayrollPeriodTransaction.Amount;
        //                     until PayrollPeriodTransaction.Next() = 0;
        //                 end;
                        
        //             until PayrollTransactionCode.Next() = 0;

        //         end;
        //         if TransactionSum <> 0 then begin
        //                     TransactionCount += 1;
        //                     //Result += ' ' + PayrollTransactionCode."Transaction Code";
        //                 end;

        //     end;
        //     trigger OnPreDataItem()
        //     begin
        //         TransactionCount := 0;
        //         Result := '';
        //         Agg := 0;
        //     end;
        // }
        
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
