table 52203670 "Professional Bodies"
{
    DrillDownPageID = "Proffesional Bodies";
    LookupPageID = "Proffesional Bodies";

    fields
    {
        field(1; "Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(2; Name; Text[100])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
        }
    }

    fieldgroups
    {
    }
}

