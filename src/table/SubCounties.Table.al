table 52203700 "Sub-Counties"
{
    DrillDownPageID = "Sub-Counties";
    LookupPageID = "Sub-Counties";

    fields
    {
        field(1; County; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Sub-County"; Text[100])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; County, "Sub-County")
        {
        }
    }

    fieldgroups
    {
    }
}

