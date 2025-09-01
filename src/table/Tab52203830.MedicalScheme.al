table 52203830 "Medical Scheme"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Scheme Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Scheme Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Active,"In-Active";
            OptionCaption = 'Active,In-Active';
        }
        field(6; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Scheme Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}