table 52203831 "Medical Scheme Categories"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Category; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Scheme Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Medical Scheme" where(Status = const(Active));
        }
    }

    keys
    {
        key(Key1; Category)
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