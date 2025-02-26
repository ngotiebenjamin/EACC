table 52203477 "Education Level"
{
    LookupPageId = "Education Level";
    DrillDownPageId = "Education Level";

    fields
    {
        field(1; Level; Code[50])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; Level)
        {
        }
    }

    fieldgroups
    {
    }
}

