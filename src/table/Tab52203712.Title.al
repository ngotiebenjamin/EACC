table 52203712 Title
{
    DrillDownPageID = Titles;
    LookupPageID = Titles;

    fields
    {
        field(1; Title; Code[20])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; Title)
        {
        }
    }

    fieldgroups
    {
    }
}

