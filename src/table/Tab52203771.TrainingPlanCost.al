table 52203771 "Training Plan Cost"
{
    Caption = 'Training Plan Cost';
    LookupPageId = "Training Plan Cost";
    DrillDownPageId = "Training Plan Cost";
       fields
    {
        field(1; "Training Calender"; Code[20])
        {
            
        }
        field(2;"Plan Line No.";Integer)
        {
            
        }
        field(3; "Line No"; Integer)
        {
            AutoIncrement = true;
            
        }
        field(4; "Cost Description"; Text[100])
        {
            
            TableRelation = "Training Cost";
            trigger OnValidate()
            var
                TrainingPlanCost: Record "Training Plan Cost";
                begin
                    TrainingPlanCost.Reset();
                    TrainingPlanCost.SetRange("Training Calender",Rec."Training Calender");
                    TrainingPlanCost.SetRange("Plan Line No.",Rec."Plan Line No.");
                    TrainingPlanCost.SetRange("Cost Description",Rec."Cost Description");
                    if TrainingPlanCost.FindFirst() then
                        Error('%1 cost already exists for this training Plan line.',Rec."Cost Description");
                end;
        }
        field(5; Amount; Decimal)
        {
            
        }
        
        field(6; Editable; Boolean)
        {
            
        }
        field(7;"Training Calendar"; Code[50])
        {
            TableRelation = "Training Calender"."Calender Code";
        }
        field(8;"Need Type";Option)
        {
            OptionCaption = 'Individual,Group Training';
            OptionMembers = Individual,"Group Training";
        }
         field(9; "Total Cost"; Decimal)
        {
           FieldClass = FlowField;
            CalcFormula = Sum("Training Plan Cost".Amount WHERE("Training Calender" = field("Training Calender"),"Plan Line No."=field("Plan Line No.")));
            Editable = false;
        }
        field(10;"Employee No"; Code[20])
        {
            TableRelation = Employee;
        }
    }
  

    keys
    {
        key(Key1; "Training Calender","Plan Line No.", "Line No")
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
    begin
        HumanResourceSetup.Get();
        if Rec."Training Calendar"=''then begin
             TrainingCalender.Reset();
             TrainingCalender.SetRange(Closed, false);
             TrainingCalender.SetRange("Current Period", true);
             if TrainingCalender.FindFirst() then
               Validate("Training Calendar", TrainingCalender."Calender Code");
        end;
        Rec."Line No" := GetNextEntryNo();
    end;
    var
    TrainingCalender: Record "Training Calender";

     procedure GetNextEntryNo(): Integer;
    var
    TrainingPlanCost: Record "Training Plan Cost";
    begin
        TrainingPlanCost.Reset();
        TrainingPlanCost.SetRange("Training Calender",Rec."Training Calender");
        TrainingPlanCost.SetRange("Plan Line No.",Rec."Plan Line No.");
        if TrainingPlanCost.FindLast() then 
            exit(TrainingPlanCost."Line No" +1)
        else
           exit(1);
    end;
}


