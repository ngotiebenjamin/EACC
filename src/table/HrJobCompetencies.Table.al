table 52203544 "Hr Job Competencies"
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
     procedure GetLastEntryNo(): Integer;
    var
        FindRecordManagement: Codeunit "Find Record Management";
    begin
        exit(FindRecordManagement.GetLastEntryIntFieldValue(Rec, FieldNo("Line No")))
    end;
}

