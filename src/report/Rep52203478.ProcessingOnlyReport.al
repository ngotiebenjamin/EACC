report 52203478 "Processing Only Report"
{
    ApplicationArea = All;
    Caption = 'Processing Only Report';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    
    Permissions =tabledata "Approval Entry" =RMID;
    dataset
    {
        dataitem("Approval Entry"; "Approval Entry")
        {
            trigger OnAfterGetRecord()
            begin
                Validate(Status,Status::Open);
                "Approval Entry".Modify();
            end;
            trigger OnPreDataItem()
            begin
                Setfilter("Document No.", '%1|%2|%3|%4', 'JREQ-000101', 'JREQ-000102', 'JREQ-000103', 'JREQ-000104');
               SetRange(Status,Status::Created);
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
