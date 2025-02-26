table 52203572 "Interview Preference"
{
    DrillDownPageID = "Interview Preference";
    LookupPageID = "Interview Preference";

    fields
    {
        field(1; "Shortlist Preference"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Send Regret Letter"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(3; "Send offer Letter"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Send Polite Regret"; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Shortlist Preference")
        {
        }
    }

    fieldgroups
    {
    }
}

