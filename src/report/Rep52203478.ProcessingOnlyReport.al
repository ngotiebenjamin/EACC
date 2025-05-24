report 52203478 "Processing Only Report"
{
    ApplicationArea = All;
    Caption = 'Processing Only Report';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    
    Permissions =tabledata "G/L Account" =RMID;
    dataset
    {
        dataitem("Job Requisition";"Job Requisition")
        {
            trigger OnAfterGetRecord()
            var
            Factory: Codeunit IanSoftFactory;
            begin
                Factory.GetBudgetCode("Created on");
                Modify();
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
