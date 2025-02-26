table 52203729 "Training Sources"
{
    DrillDownPageID = "Training Sources";
    LookupPageID = "Training Sources";

    fields
    {
        field(1; Source; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(2; "From PMS"; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; Source)
        {
        }
    }

    fieldgroups
    {
    }
}

