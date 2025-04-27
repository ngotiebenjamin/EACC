table 52203773 "Training Evaluation Line"
{
    Caption = 'Training Evaluation Lines';
    LookupPageId = "Training Evaluation Lines";
    DrillDownPageId = "Training Evaluation Lines";
    
    fields
    {
        field(1; "Evaluation No."; Code[20])
        {
            Caption = 'Evaluation No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Area Of Study"; Text[200])
        {
            Caption = 'Area Of Study';
        }
        field(4; Relevance; Text[100])
        {
            Caption = 'Relevance';
            TableRelation =Relevance;
            ValidateTableRelation=false;
        }
        field(5; "Impact On Work Delivery"; Text[200])
        {
            Caption = 'Impact On Work Delivery';
        }
        field(6; Remark; Text[200])
        {
            Caption = 'Remark';
        }
        field(7; Recommended; Boolean)
        {
            Caption = 'Recommended';
        }
    }
    keys
    {
        key(PK; "Evaluation No.","Line No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
    TrainingEvaluationLine: Record "Training Evaluation Line";
    begin
        TrainingEvaluationLine.Reset();
        TrainingEvaluationLine.SetRange("Evaluation No.", "Evaluation No.");
        if TrainingEvaluationLine.FindLast() then
            "Line No." := TrainingEvaluationLine."Line No." + 1
        else
            "Line No." := 1;
    end;
}
