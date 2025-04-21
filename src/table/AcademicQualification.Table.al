table 52203423 "Academic Qualification"
{
    DrillDownPageID = "Academic Qualification";
    LookupPageID = "Academic Qualification";

    fields
    {
        field(1; Level; Text[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Education Level".Level;
        }
        field(2; Qualification; Text[150])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Academic Sector"; Text[50])
        {
            TableRelation = "Academic Sectors";
        }
    }

    keys
    {
        key(Key1; Level, "Academic Sector", Qualification)
        {
            Clustered = true;
        }
       
    }

    fieldgroups
    {
    }
}

