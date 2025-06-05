codeunit 52203436 "Close Payroll Period"
{

    trigger OnRun()
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeTransferTransactions(PayrollPeriods: Record "Payroll Periods")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnAfterCloseTransferTransactions(PayrollPeriods: Record "Payroll Periods")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnClosePayrollPeriod(PayrollPeriods: Record "Payroll Periods")
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Release Custom Documents", 'IanOnAfterReleasePayroll', '', false, false)]
    local procedure IanReleasePayroll(PayrollPeriods: Record "Payroll Periods")
    begin
        IanOnClosePayrollPeriod(PayrollPeriods);
    end;
    

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Close Payroll Period", 'IanOnClosePayrollPeriod', '', false, false)]
    local procedure IanTransferTransactions(PayrollPeriods: Record "Payroll Periods")
    var
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        NextPeriod: Date;
        PayrollTransactionCode: Record "Payroll Transaction Code";
    begin
        IanOnBeforeTransferTransactions(PayrollPeriods);

        NextPeriod := CalcDate('CM+1D', PayrollPeriods."Start Date");

        PayrollEmployeeTransaction.Reset();
        PayrollEmployeeTransaction.SetRange("Payroll Period", PayrollPeriods."Start Date");
        if PayrollEmployeeTransaction.FindSet then begin
            repeat
                if PayrollTransactionCode.Get(PayrollEmployeeTransaction."Transaction Code") then begin
                    if (not PayrollEmployeeTransaction."Temporary Transaction") then
                        if not (PayrollTransactionCode."Special Transactions" in [PayrollTransactionCode."Special Transactions"::"Imprest Recovery"]) then
                            PayrollEmployeeTransaction.Rename(PayrollEmployeeTransaction."Employee Code", PayrollEmployeeTransaction."Transaction Code"
                                                          , NextPeriod, Date2DMY(NextPeriod, 2), Date2DMY(NextPeriod, 3))
                        else
                            PayrollEmployeeTransaction.Delete;
                end;
            until PayrollEmployeeTransaction.Next = 0;
        end;

        IanOnAfterCloseTransferTransactions(PayrollPeriods);
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Close Payroll Period", 'IanOnAfterCloseTransferTransactions', '', false, false)]
    local procedure IanCreateTheNewPeriod(PayrollPeriods: Record "Payroll Periods")
    var
        PayrollPeriodsVar: Record "Payroll Periods";
        NextPeriod: Date;
    begin
        NextPeriod := CalcDate('CM+1D', PayrollPeriods."Start Date");
        PayrollPeriodsVar.Init;
        PayrollPeriodsVar."Period Name" := Format(NextPeriod, 0, '<Month text>-<Year4>');
        PayrollPeriodsVar."Start Date" := NextPeriod;
        PayrollPeriodsVar."End Date" := CalcDate('CM', NextPeriod);
        PayrollPeriodsVar."Period Month" := Date2DMY(NextPeriod, 2);
        PayrollPeriodsVar."Period Year" := Date2DMY(NextPeriod, 3);
        PayrollPeriodsVar."Created By" := UserId;
        PayrollPeriodsVar."Created On" := Today;
        PayrollPeriodsVar.Insert;

        IanCloseTheOldPeriod(PayrollPeriods, PayrollPeriodsVar."Period Name");
    end;

    local procedure IanCloseTheOldPeriod(var PayrollPeriods: Record "Payroll Periods"; NextPeriodName: Text)
    begin
        PayrollPeriods.Closed := true;
        PayrollPeriods."Closed By" := UserId;
        PayrollPeriods."Closed On" := Today;
        PayrollPeriods.Modify(true);

        Message('[%1] successfully closed and [%2] opened', PayrollPeriods."Period Name", NextPeriodName);
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Close Payroll Period", 'IanOnBeforeTransferTransactions', '', false, false)]
    local procedure IanUpdateBalances(PayrollPeriods: Record "Payroll Periods")
    var
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
    begin
        PayrollEmployeeTransaction.Reset();
        PayrollEmployeeTransaction.SetRange("Payroll Period", PayrollPeriods."Start Date");
        if PayrollEmployeeTransaction.FindSet then begin
            repeat
                if PayrollTransactionCode.Get(PayrollEmployeeTransaction."Transaction Code") then begin
                    if PayrollTransactionCode."Balance Type" in [PayrollTransactionCode."Balance Type"::Reducing] then begin
                        PayrollEmployeeTransaction.Balance := PayrollEmployeeTransaction.Balance - PayrollEmployeeTransaction.Amount;
                        if PayrollEmployeeTransaction.Balance <= 0 then
                            PayrollEmployeeTransaction.Delete;
                    end;
                    if PayrollTransactionCode."Balance Type" in [PayrollTransactionCode."Balance Type"::Increasing] then begin
                        PayrollEmployeeTransaction.Balance := PayrollEmployeeTransaction.Balance + PayrollEmployeeTransaction.Amount;
                        PayrollEmployeeTransaction.Modify(true);
                    end;
                end;
            until PayrollEmployeeTransaction.Next = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Close Payroll Period", 'IanOnBeforeTransferTransactions', '', false, false)]
    local procedure IanIncrementExecutedPeriods(PayrollPeriods: Record "Payroll Periods")
    var
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
    begin
        PayrollEmployeeTransaction.Reset();
        PayrollEmployeeTransaction.SetRange("Payroll Period", PayrollPeriods."Start Date");
        PayrollEmployeeTransaction.SetFilter("No Of Periods", '>%1', 0);
        if PayrollEmployeeTransaction.FindSet then begin
            repeat
                PayrollEmployeeTransaction."Executed periods" += 1;
                PayrollEmployeeTransaction.Modify(true);
                if PayrollEmployeeTransaction."Executed periods" = PayrollEmployeeTransaction."No Of Periods" then
                    PayrollEmployeeTransaction.Delete;
            until PayrollEmployeeTransaction.Next = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Close Payroll Period", 'IanOnAfterCloseTransferTransactions', '', false, false)]
    local procedure IanDropCompletedExecutedPeriods(PayrollPeriods: Record "Payroll Periods")
    var
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
    begin
        // PayrollEmployeeTransaction.Reset();
        // PayrollEmployeeTransaction.SETFILTER("No Of Periods",'>%1',0);
        // PayrollEmployeeTransaction.SETFILTER("No Of Periods",'=%1',PayrollEmployeeTransaction."Executed periods");
        // IF PayrollEmployeeTransaction.FINDSET THEN
        //  BEGIN
        //    PayrollEmployeeTransaction.DELETEALL;
        //  END;
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Close Payroll Period", 'IanOnAfterCloseTransferTransactions', '', false, false)]
    local procedure IanDropVariedAndZeroBalanceTransaction(PayrollPeriods: Record "Payroll Periods")
    var
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
    begin
        PayrollEmployeeTransaction.Reset();
        PayrollEmployeeTransaction.SetFilter("No Of Periods", '=%1', 0);
        if PayrollEmployeeTransaction.FindSet then begin
            repeat
                if PayrollTransactionCode.Get(PayrollEmployeeTransaction."Transaction Code") then begin
                    if PayrollTransactionCode.Frequency in [PayrollTransactionCode.Frequency::Varied] then begin
                        PayrollEmployeeTransaction.Delete
                    end;
                end;
            //    IF PayrollTransactionCode."Balance Type" IN [PayrollTransactionCode."Balance Type"::Reducing] THEN
            //      IF PayrollEmployeeTransaction.Balance<=0 THEN
            //        PayrollEmployeeTransaction.DELETE;
            until PayrollEmployeeTransaction.Next = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Close Payroll Period", 'IanOnAfterCloseTransferTransactions', '', false, false)]
    local procedure IanDeactivateEmployeesOnFinalDues(PayrollPeriods: Record "Payroll Periods")
    var
        Employee: Record Employee;
    begin
        Employee.Reset();
        Employee.SetRange("Employee Status", Employee."Employee Status"::"Pending Final Payment");
        if Employee.FindSet then begin
            Employee.Status := Employee.Status::Inactive;
            Employee.Modify(true);
        end;
    end;
}

