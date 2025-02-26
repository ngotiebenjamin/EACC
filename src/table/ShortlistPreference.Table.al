table 52203694 "Shortlist Preference"
{
    DrillDownPageID = "Shortlist Preference";
    LookupPageID = "Shortlist Preference";

    fields
    {
        field(1; "Interview Preference"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(2; Sequence; Integer)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Interview Preference")
        {
        }
    }

    fieldgroups
    {
    }
}

