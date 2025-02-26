table 52203446 "Attachement Upload Request"
{

    fields
    {
        field(1; No; Code[10])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(2; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(3; "Employee Name"; Text[30])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(4; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(5; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(6; "Job Grade"; Code[10])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(7; "Created on"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(8; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(9; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(10; Status; Option)
        {
            DataClassification = CustomerContent;
            Editable = false;
            OptionCaption = 'New,Pending Approval,Approved,Rejected';
            OptionMembers = New,"Pending Approval",Approved,Rejected;
        }
    }

    keys
    {
        key(Key1; No)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if No = '' then begin
            HumanResourcesSetup.Get;
            HumanResourcesSetup.TestField("Document Upload Nos.");
            No := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Document Upload Nos.", Today, true);
        end;

        "Created By" := UserId;
        "Created on" := Today;

        UserSetup.Get(UserId);
        UserSetup.TestField("Employee No.");
        "Employee No" := UserSetup."Employee No.";
        if Employee.Get(UserSetup."Employee No.") then begin
            "Employee Name" := Employee."Full Name";
            "Job Grade" := Employee.Grade;
            "Global Dimension 1 Code" := Employee."Global Dimension 1 Code";
            "Global Dimension 2 Code" := Employee."Global Dimension 2 Code";
        end;
    end;

    var
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        UserSetup: Record "User Setup";
        Employee: Record Employee;
}

