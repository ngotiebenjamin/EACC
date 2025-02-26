table 52203733 "Type of Complaint"
{
    DrillDownPageID = "Type of Complaints";
    LookupPageID = "Type of Complaints";

    fields
    {
        field(1; Complaint; Text[50])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; Complaint)
        {
        }
    }

    fieldgroups
    {
    }
}

