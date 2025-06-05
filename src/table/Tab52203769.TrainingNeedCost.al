table 52203769 "Training Need Cost"
{
    Caption = 'Training Need Cost';
    
    fields
    {
        field(1; "Need No."; Code[20])
        {
            
        }
        field(2; "Cost Description"; Text[100])
        {
            
            TableRelation = "Training Cost";
            trigger OnValidate()
            var
                TrainingCost: Record "Training Need Cost";
                begin
                    TrainingCost.Reset();
                    TrainingCost.SetRange("Need No.",Rec."Need No.");
                    TrainingCost.SetRange("Cost Description",Rec."Cost Description");
                    if TrainingCost.FindFirst() then
                        Error('%1 cost already exists for this training need.',Rec."Cost Description");
                end;
        }
        field(3; Amount; Decimal)
        {
            
        }
        field(4; "Line No"; Integer)
        {
           // AutoIncrement = true;
            
        }
        field(5; Editable; Boolean)
        {
            
        }
        field(6;"Training Calendar"; Code[50])
        {
            TableRelation = "Training Calender"."Calender Code";
        }
        field(7;"Need Type";Option)
        {
            OptionCaption = 'Individual,Group Training';
            OptionMembers = Individual,"Group Training";
        }
         field(8; "Total Cost"; Decimal)
        {
           FieldClass = FlowField;
            CalcFormula = Sum("Training Need Cost".Amount WHERE("Need No." = field("Need No.")));
            Editable = false;
        }
    }
  

    keys
    {
        key(Key1; "Need No.", "Line No")
        {
        }
        Key(Key2; "Need Type")
        {
        }
    }

    fieldgroups
    {
    }
      trigger OnInsert()
    var
    NoSeries: Codeunit "No. Series";
    HumanResourceSetup: Record "Human Resources Setup";
    TrainingNeedCost: Record "Training Need Cost";
    begin
        HumanResourceSetup.Get();
        if Rec."Training Calendar"=''then begin
             TrainingCalender.Reset();
        TrainingCalender.SetRange(Closed, false);
        TrainingCalender.SetRange("Current Period", true);
        if TrainingCalender.FindFirst() then
            Validate("Training Calendar", TrainingCalender."Calender Code");
        end;
        TrainingNeedCost.Reset();
        TrainingNeedCost.SetRange("Need No.", Rec."Need No.");
        if TrainingNeedCost.FindLast() then
            Rec."Line No" := TrainingNeedCost."Line No" + 1
        else
            Rec."Line No" := 1;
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


