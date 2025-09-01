table 52203825 Strategies
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Strategic Objective"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "External Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(3; Strategies; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Strategic Objective", "External Line No.", "Line No.")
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