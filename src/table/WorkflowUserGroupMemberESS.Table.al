table 52203738 "Workflow User Group Member ESS"
{
    Caption = 'Workflow User Group Member ess';
    ReplicateData = false;

    fields
    {
        field(1; "Workflow User Group Code"; Code[20])
        {
            Caption = 'Workflow User Group Code';
            TableRelation = "Workflow User Group".Code;
        }
        field(2; "Approver No."; Code[50])
        {
            Caption = 'Approver No';
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            var
                UserSetup: Record "User Setup";
                WorkflowUserGroupMember: Record "Workflow User Group Member ESS";
                SequenceNo: Integer;
            begin
                if "Approver No." = '' then
                    exit;
                Employee.Get("Approver No.");

                "Approver Name" := Employee."Full Name";

                if "Sequence No." = 0 then begin
                    SequenceNo := 1;
                    WorkflowUserGroupMember.SetCurrentKey("Workflow User Group Code", "Sequence No.");
                    WorkflowUserGroupMember.SetRange("Workflow User Group Code", "Workflow User Group Code");
                    WorkflowUserGroupMember.SetRange("Sender No.", Rec."Sender No.");
                    if WorkflowUserGroupMember.FindLast then
                        SequenceNo := WorkflowUserGroupMember."Sequence No." + 1;
                    Validate("Sequence No.", SequenceNo);
                end;
            end;
        }
        field(3; "Sequence No."; Integer)
        {
            Caption = 'Sequence No.';
            MinValue = 1;
        }
        field(4; "Sender No."; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if "Sender No." = '' then
                    exit;
                Employee.Get("Sender No.");

                "Sender Name" := Employee."Full Name";
            end;
        }
        field(5; "Sender Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Approver Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Workflow User Group Code", "Approver No.", "Sender No.")
        {
        }
        key(Key2; "Workflow User Group Code", "Sequence No.", "Approver No.")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Employee: Record Employee;
}

