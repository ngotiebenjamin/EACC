report 52203478 "Processing Only Report"
{
    ApplicationArea = All;
    Caption = 'Processing Only Report';
     UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    
    Permissions =tabledata "G/L Account" =RMID;
    dataset
    {
        dataitem(Employee; Employee)
        {
            trigger OnAfterGetRecord()
            var
                PayrollSalaryCard: Record "Payroll Salary Card";
            begin
                if "Employment Date" = 0D then
                    "Employment Date" := DMY2Date(01, 06, 2025);
                Modify();
            end;

            trigger OnPreDataItem()
            begin
                setrange("Type of Employee", "Type of Employee"::Seconded);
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

    trigger OnPostReport()
    begin
        Message('Done');
    end;
 
}
