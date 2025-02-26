table 52203463 "Cost Staging Breakdown"
{
    DrillDownPageID = "Staging Cost Breakdown";
    LookupPageID = "Staging Cost Breakdown";

    fields
    {
        field(1; "Application No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Cost Description"; Text[30])
        {
            DataClassification = CustomerContent;
            TableRelation = "Training Cost";
        }
        field(3; Amount; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(5; Editable; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Application No", "Line No", "Employee No")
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

