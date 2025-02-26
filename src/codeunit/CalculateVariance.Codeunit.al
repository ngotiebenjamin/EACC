codeunit 52203432 "Calculate Variance"
{

    trigger OnRun()
    begin
        //IanCalculateVariance(090121D,100121D);
    end;

    var
        DetailedPayrollVariance: Record "Detailed Payroll Variance";
        IsinPrevious: Boolean;
        IsinCurrent: Boolean;

    procedure IanCalculateVariance(PreviousPeriod: Date; CurrentPeriod: Date)
    var
        Employee: Record Employee;
        PayrollTransactionCode: Record "Payroll Transaction Code";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PreviousAmount: Decimal;
        CurrentAmount: Decimal;
        Variance: Decimal;
        ProgressWindow: Dialog;
    begin
        PayrollTransactionCode.Reset();
        if PayrollTransactionCode.FindSet then begin
            ProgressWindow.Open('Going Through transaction : #1######### \ Employee : #2######### \ Period : #3###### Period #4######');
            repeat
                ProgressWindow.Update(1, PayrollTransactionCode."Transaction Name");
                Employee.Reset();
                if Employee.FindSet then begin
                    repeat
                        CurrentAmount := 0;
                        PreviousAmount := 0;
                        Variance := 0;
                        IsinCurrent := false;
                        IsinPrevious := false;
                        ProgressWindow.Update(2, Employee."Full Name");
                        PayrollPeriodTransaction.Reset();
                        PayrollPeriodTransaction.SetRange("Transaction Code", PayrollTransactionCode."Transaction Code");
                        PayrollPeriodTransaction.SetRange("Payroll Period", CurrentPeriod);
                        PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                        if PayrollPeriodTransaction.FindFirst() then begin
                            ProgressWindow.Update(3, Format(PayrollPeriodTransaction."Payroll Period"));
                            IsinCurrent := true;
                            CurrentAmount := PayrollPeriodTransaction.Amount;
                            Variance := PayrollPeriodTransaction.Amount;
                        end else
                            CurrentAmount := 0;

                        PayrollPeriodTransaction.Reset();
                        PayrollPeriodTransaction.SetRange("Transaction Code", PayrollTransactionCode."Transaction Code");
                        PayrollPeriodTransaction.SetRange("Payroll Period", PreviousPeriod);
                        PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                        if PayrollPeriodTransaction.FindFirst() then begin
                            IsinPrevious := true;
                            ProgressWindow.Update(4, Format(PayrollPeriodTransaction."Payroll Period"));
                            PreviousAmount := PayrollPeriodTransaction.Amount;
                            Variance := PayrollPeriodTransaction.Amount;
                        end else
                            PreviousAmount := 0;

                        if (PreviousAmount <> 0) and (CurrentAmount <> 0) then
                            if PreviousAmount <> CurrentAmount then begin
                                Variance := CurrentAmount - PreviousAmount;
                            end;

                        if not IsinCurrent and IsinPrevious then
                            IanPopulateVarianceTable(Employee."No.", Employee."Full Name", PreviousPeriod, CurrentPeriod,
                                                     CurrentAmount, PreviousAmount, Variance, 100, PayrollTransactionCode."Transaction Code",
                                                     PayrollTransactionCode."Transaction Name");
                        if IsinCurrent and not IsinPrevious then
                            IanPopulateVarianceTable(Employee."No.", Employee."Full Name", PreviousPeriod, CurrentPeriod,
                                                     CurrentAmount, PreviousAmount, Variance, 100, PayrollTransactionCode."Transaction Code",
                                                     PayrollTransactionCode."Transaction Name");

                        if ((Variance <> 0) and (CurrentAmount <> 0)) then
                            IanPopulateVarianceTable(Employee."No.", Employee."Full Name", PreviousPeriod, CurrentPeriod,
                                                     CurrentAmount, PreviousAmount, Variance, (Variance / CurrentAmount * 100), PayrollTransactionCode."Transaction Code",
                                                     PayrollTransactionCode."Transaction Name");
                    until Employee.Next = 0;
                end;

            until PayrollTransactionCode.Next = 0;
        end;
    end;

    local procedure IanPopulateVarianceTable(EmployeeNo: Code[20]; EmployeeName: Text; PreviousPeriod: Date; CurrentPeriod: Date; CurrentAmount: Decimal; PreviousAmount: Decimal; Variance: Decimal; PercentageVariance: Decimal; TransactionCode: Code[50]; TransactionName: Text)
    var
        DetailedPayrollVariance: Record "Detailed Payroll Variance";
    begin
        DetailedPayrollVariance.Init;
        DetailedPayrollVariance."Entry No" := DetailedPayrollVariance.Count + 1;
        DetailedPayrollVariance."Transaction Code" := TransactionCode;
        DetailedPayrollVariance."Transaction Name" := TransactionName;
        DetailedPayrollVariance."Employee No." := EmployeeNo;
        DetailedPayrollVariance."Employee Name" := EmployeeName;
        DetailedPayrollVariance."Current Period" := CurrentPeriod;
        DetailedPayrollVariance."Previous Period" := PreviousPeriod;
        DetailedPayrollVariance."Previous Amount" := PreviousAmount;
        DetailedPayrollVariance."Current Amount" := CurrentAmount;
        DetailedPayrollVariance.Variance := Variance;
        DetailedPayrollVariance.Percentage := PercentageVariance;
        DetailedPayrollVariance.Nature := DetailedPayrollVariance.Nature::Detailed;
        DetailedPayrollVariance.Insert;
    end;

    procedure IanGetLeaversAndJoimers(PreviousPeriod: Date; CurrentPeriod: Date)
    var
        Employee: Record Employee;
        PayrollTransactionCode: Record "Payroll Transaction Code";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PreviousAmount: Decimal;
        CurrentAmount: Decimal;
        Variance: Decimal;
        ProgressWindow: Dialog;
        IsInPrevious: Boolean;
        IsInCurrent: Boolean;
        DetailedPayrollVariance: Record "Detailed Payroll Variance";
    begin
        Employee.Reset();
        if Employee.FindSet then begin
            ProgressWindow.Open('Checking for : #######1##################');
            repeat
                ProgressWindow.Update(1, Employee."Full Name");
                IsInPrevious := false;
                IsInCurrent := false;
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                PayrollPeriodTransaction.SetRange("Payroll Period", PreviousPeriod);
                PayrollPeriodTransaction.SetRange("Transaction Code", 'GPAY');
                if PayrollPeriodTransaction.FindFirst() then begin
                    IsInPrevious := true;
                    PreviousAmount := PayrollPeriodTransaction.Amount;
                end;
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Employee Code", Employee."No.");
                PayrollPeriodTransaction.SetRange("Payroll Period", CurrentPeriod);
                PayrollPeriodTransaction.SetRange("Transaction Code", 'GPAY');
                if PayrollPeriodTransaction.FindFirst() then begin
                    IsInCurrent := true;
                    CurrentAmount := PayrollPeriodTransaction.Amount;
                end;

                if IsInPrevious and not IsInCurrent then begin
                    DetailedPayrollVariance.Init;
                    DetailedPayrollVariance."Entry No" := DetailedPayrollVariance.Count + 1;
                    DetailedPayrollVariance."Transaction Code" := 'GPAY';
                    DetailedPayrollVariance."Transaction Name" := 'Gross Pay';
                    DetailedPayrollVariance."Employee No." := Employee."No.";
                    DetailedPayrollVariance."Employee Name" := Employee."Full Name";
                    DetailedPayrollVariance."Current Period" := CurrentPeriod;
                    DetailedPayrollVariance."Previous Period" := PreviousPeriod;
                    DetailedPayrollVariance."Previous Amount" := PreviousAmount;
                    DetailedPayrollVariance."Current Amount" := CurrentAmount;
                    DetailedPayrollVariance.IsInPrevious := true;
                    DetailedPayrollVariance.IsnInCurrent := false;
                    DetailedPayrollVariance.Variance := PreviousAmount;
                    DetailedPayrollVariance.Nature := DetailedPayrollVariance.Nature::Existence;
                    DetailedPayrollVariance.Insert;
                end;
                if not IsInPrevious and IsInCurrent then begin
                    DetailedPayrollVariance.Init;
                    DetailedPayrollVariance."Entry No" := DetailedPayrollVariance.Count + 1;
                    DetailedPayrollVariance."Transaction Code" := 'GPAY';
                    DetailedPayrollVariance."Transaction Name" := 'Gross Pay';
                    DetailedPayrollVariance."Employee No." := Employee."No.";
                    DetailedPayrollVariance."Employee Name" := Employee."Full Name";
                    DetailedPayrollVariance."Current Period" := CurrentPeriod;
                    DetailedPayrollVariance."Previous Period" := PreviousPeriod;
                    DetailedPayrollVariance."Previous Amount" := PreviousAmount;
                    DetailedPayrollVariance."Current Amount" := CurrentAmount;
                    DetailedPayrollVariance.Variance := PreviousAmount;
                    DetailedPayrollVariance.IsInPrevious := false;
                    DetailedPayrollVariance.IsnInCurrent := true;
                    DetailedPayrollVariance.Nature := DetailedPayrollVariance.Nature::Existence;
                    DetailedPayrollVariance.Insert;
                end;
            until Employee.Next = 0;
            ProgressWindow.Close;
        end;
    end;
}

