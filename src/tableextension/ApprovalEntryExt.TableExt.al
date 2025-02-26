tableextension 52203424 "Approval Entry Ext" extends "Approval Entry"
{
     LookupPageId = "Approval Entries";
     DrillDownPageId = "Approval Entries";
    fields
    {
        // modify("Sender ID")
        // {
        //     Width = 100;
        // }
        // modify("Approver ID")
        // {
        //     Width = 100;
        // }
        field(70006; "Current Round"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70000; "Journal Batch Name"; Code[100])
        {
            DataClassification = CustomerContent;
        }
        field(70001; "Approval Number"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(70002; "Sender No"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            var
                Employee: Record Employee;
            begin
                if Employee.Get("Sender No") then
                    "Sender Name" := Employee."Full Name";
            end;
        }
        field(70003; "Approver No"; Code[20])
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                Employee: Record Employee;
            begin
                if Employee.Get("Approver No") then
                    "Approver Name" := Employee."Full Name";
            end;
        }
        field(70004; "Approver Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(70005; "Sender Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        modify("Approver ID")
        {
            trigger OnAfterValidate()
            var
            UserSetup: Record "User Setup";
            begin
                if UserSetup.Get("Approver ID") then begin
                    if not UserSetup."Approval Administrator" then begin
                        Validate("Approver No",GetEmployeeNo("Approver ID"));
                    end;
                end;
            end;
        }
    }

    local Procedure GetEmployeeNo("User Id": Code[50]):code[20]
    var
    UserSetup: Record "User Setup";
    begin
        if UserSetup.Get("User Id") then
            exit(UserSetup."Employee No.");
    end;
}