table 52203586 "Job Succession Competencies"
{
    DrillDownPageID = "Job Competencies";
    LookupPageID = "Job Competencies";

    fields
    {
        field(1; "Job ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(2; "Competence Description"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(4; "Succession No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Job ID", "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

