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
        field(7; "Training Calendar"; Code[50])
        {
            TableRelation = "Training Calender"."Calender Code";
        }
    }
  

    keys
    {
        key(Key1; "Application No", "Employee No", "Line No")
        {
        }
        Key(Key2; "Training Calendar")
        {
        }
    }

    fieldgroups
    {
    }
      trigger OnInsert()
    var
    AcademicTraining: Record "Academic Training";
    NoSeries: Codeunit "No. Series";
    HumanResourceSetup: Record "Human Resources Setup";
    begin
        HumanResourceSetup.Get();
        
        Rec.Validate("Training Calendar",AcademicTraining."Training Calender");
        if Rec."Training Calendar"=''then begin
             TrainingCalender.Reset();
        TrainingCalender.SetRange(Closed, false);
        TrainingCalender.SetRange("Current Period", true);
        if TrainingCalender.FindFirst() then
            Validate("Training Calendar", TrainingCalender."Calender Code");
        end;
    end;
    var
    TrainingCalender: Record "Training Calender";

     procedure GetLastEntryNo(): Integer;
    var
        FindRecordManagement: Codeunit "Find Record Management";
    begin
        exit(FindRecordManagement.GetLastEntryIntFieldValue(Rec, FieldNo("Line No")))
    end;
}

