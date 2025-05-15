report 52203478 "Processing Only Report"
{
    ApplicationArea = All;
    Caption = 'Processing Only Report';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    
    Permissions =tabledata "G/L Account" =RMID;
    dataset
    {
        dataitem("Payroll Employee Transaction"; "Payroll Employee Transaction")
        {
            trigger OnAfterGetRecord()
            var

            begin
                if Balance <= 0 then
                    exit;
                PayrollEmployeeTransaction.Reset();
                PayrollEmployeeTransaction.SetRange("Employee Code", "Payroll Employee Transaction"."Employee Code");
                PayrollEmployeeTransaction.SetRange("Transaction Code", "Payroll Employee Transaction"."Transaction Code");
                PayrollEmployeeTransaction.SetRange("Period Month", 3);
                if PayrollEmployeeTransaction.FindFirst() then begin
                    PayrollTransactionCode.Get(PayrollEmployeeTransaction."Transaction Code");
                    IF PayrollTransactionCode."Exempt Interest" OR (PayrollTransactionCode."Balance Type" <> PayrollTransactionCode."Balance Type"::None) THEN
                        CurrReport.Skip();
                    Bal := Balance;
                    Balance := Balance -
                        PayrollEmployeeTransaction.Amount;
                    if Bal < Balance then
                        CurrReport.Skip();
                    if (Balance > 0) then
                        modify;
                end;
            end;
            trigger OnPreDataItem()
            begin
                Setfilter(Balance, '>%1', 0);
                SetRange("Exempt from Interest", false);
                setrange("Period Month", 4);
                setrange("Employee Code", '=%1','2015045');
                Evaluate(ActTime, '08:00:00');
                Yesterday := Today - 1;
                Setfilter("Transaction Name", 'Loan -*');
                Setfilter(SystemModifiedAt, '<%1', CreateDateTime(Yesterday, ActTime));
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
        ActTime: Time;
        Yesterday: Date;
    Mystep: Text[20];
        Emp: Record Employee;
        PayrollEmployeeTransaction: Record "Payroll Period Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        Bal: Decimal;
     local Procedure GetEmployeeNo("User Id": Code[50]):code[20]
    var
    UserSetup: Record "User Setup";
    begin
        UserSetup.Get("User Id");
        if UserSetup."Employee No." = '' then
            Error('Employee No. is not defined for this User Id %1.', "User Id");
        exit(UserSetup."Employee No.");
    end;
 
}
