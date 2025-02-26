table 52203464 Counties
{
    DrillDownPageID = Counties;
    LookupPageID = Counties;

    fields
    {
        field(1; County; Text[100])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; County)
        {
        }
    }

    fieldgroups
    {
    }
}

