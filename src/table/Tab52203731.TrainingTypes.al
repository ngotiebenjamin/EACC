table 52203731 "Training Types"
{
    DrillDownPageID = "Training Types";
    LookupPageID = "Training Types";

    fields
    {
        field(1; "Type Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Type Description"; Text[100])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Type Code")
        {
        }
    }

    fieldgroups
    {
    }
}

