report 52203478 "Processing Only Report"
{
    ApplicationArea = All;
    Caption = 'Processing Only Report';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    
    Permissions =tabledata "G/L Account" =RMID;
    dataset
    {
        dataitem(Employee;Employee)
        {
            trigger OnAfterGetRecord()
            begin
          
            end;
            trigger OnPreDataItem()
            begin
                SetRange("Employment Date", 0D);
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
    Mystep: Text[20];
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
