table 52203727 "Training Recomendation"
{
    DrillDownPageID = "Training Recomendations";
    LookupPageID = "Training Recomendations";

    fields
    {
        field(1; Recomendation; Text[50])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; Recomendation)
        {
        }
    }

    fieldgroups
    {
    }
}

