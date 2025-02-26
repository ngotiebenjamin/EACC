table 52203556 "Imprest Purpose"
{
    DrillDownPageID = "Imprest Purpose";
    LookupPageID = "Imprest Purpose";

    fields
    {
        field(1; "Purpose Code"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Purpose Desscription"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Requires Attachment"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(4; "New Employee"; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Purpose Code")
        {
        }
    }

    fieldgroups
    {
    }
}

