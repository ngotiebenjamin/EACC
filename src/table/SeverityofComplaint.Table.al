table 52203688 "Severity of Complaint"
{
    DrillDownPageID = "Severity of Complaints";
    LookupPageID = "Severity of Complaints";

    fields
    {
        field(1; Severity; Text[50])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; Severity)
        {
        }
    }

    fieldgroups
    {
    }
}

