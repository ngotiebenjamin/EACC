table 52203439 "Appraisal Training Needs"
{
    DrillDownPageID = "Appraisal Training Need";
    LookupPageID = "Appraisal Training Need";

    fields
    {
        field(1; "Need Description"; Text[250])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Need Description")
        {
        }
    }

    fieldgroups
    {
    }
}

