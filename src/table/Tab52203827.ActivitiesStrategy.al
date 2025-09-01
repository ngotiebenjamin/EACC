table 52203827 "Activities"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Strategic Objective"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Objective Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Strategy Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Key Activity Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Activity"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Strategic Objective", "Objective Line No.", "Strategy Line No.", "Key Activity Line No.", "Line No.")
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