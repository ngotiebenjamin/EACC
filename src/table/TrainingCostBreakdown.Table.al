table 52203720 "Training Cost Breakdown"
{
    DrillDownPageID = "Training Cost Breakdown";
    LookupPageID = "Training Cost Breakdown";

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
            trigger OnValidate()
            var
                Breakdown: Record "Training Cost Breakdown";
                Amounts: Decimal;
                TrainingApplication: Record "Training Application";
            begin
                Amounts := 0;
                Breakdown.Reset();
                Breakdown.SetRange("Application No", Rec."Application No");
                Breakdown.SetFilter("Line No", '<>%1', Rec."Line No");
                if Breakdown.FindSet() then begin
                    repeat
                        Amounts := Amounts + Breakdown.Amount;
                    until Breakdown.Next = 0;
                end;

               if  TrainingApplication.Get("Application No") then begin
                if (Amounts + Rec.Amount) > ((1.2) * TrainingApplication."Expected Cost") then
                    Error('Amount cannot be in excess of 20% of Expected Cost %1', TrainingApplication."Expected Cost");
                TrainingApplication."Extra Cost" := (Amounts + Rec.Amount) - TrainingApplication."Expected Cost";
                if TrainingApplication."Extra Cost" < 0 then
                    TrainingApplication."Extra Cost" := 0;
                TrainingApplication.Modify();
               end;
            end;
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
        field(10; "Need Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Application No", "Line No", "Need Line No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        Editable := true;
    end;
}

