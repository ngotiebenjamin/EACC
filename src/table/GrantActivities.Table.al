table 52203533 "Grant Activities"
{
    DrillDownPageID = "Grant Activities";
    LookupPageID = "Grant Activities";

    fields
    {
        field(1; "Grant Activity"; Code[30])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Activity Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(3; Blocked; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Grant Activity")
        {
        }
    }

    fieldgroups
    {
    }
}

