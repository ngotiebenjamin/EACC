table 52203464 Counties
{
    DrillDownPageID = Counties;
    LookupPageID = Counties;

    fields
    {
        field(1;"County Code"; Code[10])
        {  
            Caption = 'County Code';
        }
        field(2; County; Text[100])
        {
            
        }
    }

    keys
    {
        key(Key1; "County Code")
        {
        }
    }

    fieldgroups
    {
    }
}

