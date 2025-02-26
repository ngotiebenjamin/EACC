table 52203472 "Disciplinary Case Header"
{
    DrillDownPageID = "Disciplinary Case List";
    LookupPageID = "Disciplinary Case List";

    fields
    {
        field(1; No; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Created On"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Employee No"; Code[50])
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin

                if Employee.Get("Employee No") then begin
                    "Employee Name" := Employee."Full Name";
                    "Global Dimension 1 Code" := Employee."Global Dimension 1 Code";
                    "Global Dimension 2 Code" := Employee."Global Dimension 2 Code";
                end;
            end;
        }
        field(5; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            DataClassification = CustomerContent;
        }
        field(7; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            DataClassification = CustomerContent;
        }
        field(8; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(9; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,Reported,Resolved,Archived';
            OptionMembers = New,Reported,Resolved,Archived;
        }
        field(10; Type; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Disciplinary,Grievance';
            OptionMembers = Disciplinary,Grievance;
        }
        field(11; Offender; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(12; "Name of Offender"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(13; "Type of Offense"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(14; "Offense Description"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(15; Witness; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(16; "Witness Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(17; "Witness Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Internal,External';
            OptionMembers = Internal,External;
        }
        field(18; "Police Involved"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(19; "Policy Violated"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(20; "Disciplinary Findings"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(21; Verdict; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(22; "Surcharge Employee"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(23; Amount; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(24; "HRO Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(25; "HRO Emp No"; Code[20])
        {
            DataClassification = CustomerContent;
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


        if hrSetup.Get then begin
            if Type in [Type::Disciplinary] then begin
                hrSetup.TestField("Disciplinary Cases Nos");
                No := NoSeriesManagement.GetNextNo(hrSetup."Disciplinary Cases Nos", Today, true);
            end;

            if Type in [Type::Grievance] then begin
                hrSetup.TestField("Grievances Nos");
                No := NoSeriesManagement.GetNextNo(hrSetup."Grievances Nos", Today, true);
            end;
        end;

        if UserSetup.Get(UserId) then begin
            UserSetup.TestField("Employee No.");
            if Employee.Get(UserSetup."Employee No.") then begin
                "Employee No" := Employee."No.";
                Validate("Employee No");
            end;
        end;

        "Created By" := UserId;
        "Created On" := Today;
    end;

    var
        NoSeries: Record "No. Series";
        hrSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        UserSetup: Record "User Setup";
        Employee: Record Employee;
}

