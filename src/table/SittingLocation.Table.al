table 52203695 "Sitting Location"
{
    DrillDownPageID = "Stting Locations";
    LookupPageID = "Stting Locations";

    fields
    {
        field(1; Location; Text[50])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; Location)
        {
        }
    }

    fieldgroups
    {
    }
}

