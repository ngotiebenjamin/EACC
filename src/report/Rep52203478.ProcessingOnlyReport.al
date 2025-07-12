report 52203478 "Processing Only Report"
{
    ApplicationArea = All;
    Caption = 'Processing Only Report';
     UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    
    Permissions =tabledata "KRA List" =RMID;
    dataset
    {
        dataitem(Employee;Employee)
        {
           trigger OnAfterGetRecord()
           var
           PayrollSalaryCard: Record "Payroll Salary Card";
           begin
            if Not PayrollSalaryCard.Get(Employee."No.") then begin
                PayrollSalaryCard.Init();
                PayrollSalaryCard."Employee Code":= Employee."No.";
                PayrollSalaryCard."Pays SHIF" := true;
                if Employee."Nature Of Employment" = Employee."Nature Of Employment"::Permanent then
                PayrollSalaryCard."Pays NSSF" := true;
                PayrollSalaryCard."Pays PAYE" := true;
                PayrollSalaryCard.Insert(true);
            end;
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
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        PayrollEmployeeTransactionb: Record "Payroll Employee Transaction";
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

    trigger OnPostReport()
    begin
        Message('Done');
    end;
 
}
