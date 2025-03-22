report 52203478 "Processing Only Report"
{
    ApplicationArea = All;
    Caption = 'Processing Only Report';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    
    Permissions =tabledata "Approval Entry" =RMID;
    dataset
    {
        dataitem("Payroll Transaction Code";"Payroll Transaction Code")
        {
            trigger OnAfterGetRecord()
            begin
              
               Taxable := true;
               modify;
            end;
            trigger OnPreDataItem()
            begin
              setrange("Transaction Type", "Transaction Type"::Income);
            end;
        }
        dataitem("Approval Entry2"; "Approval Entry")
        {
            trigger OnAfterGetRecord()
            begin
                if RecordDetails = 'The record does not exist.' then
                    "Approval Entry2".Delete();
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
