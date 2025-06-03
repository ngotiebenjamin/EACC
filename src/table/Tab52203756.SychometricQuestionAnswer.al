table 52203756 "Sychometric Question Answer"
{
    Caption = 'Sychometric Question Answer';
   LookupPageId =  "Sychometric Question Answers";
   DrillDownPageId = "Sychometric Question Answers";
    
    fields
    {
        field(1; Question; Text[250])
        {
            Caption = 'Question No.';
        }
        field(2;"Line Answer No."; Integer)
        {
            Caption = 'Line Answer';
        }
        field(3; Answer; Text[200])
        {
            Caption = 'Answer';
        }
    }
    keys
    {
        key(PK; Question, "Line Answer No.")
        {
            Clustered = true;
        }
      
    }
    fieldgroups{
        fieldgroup(Brick;Answer, Question,"Line Answer No.")
        {
           
        }
       
        fieldgroup(DropDown; Answer,Question,"Line Answer No.")
        {
           
        }
    }
    trigger OnInsert()
    var
        SychometricQuestionAnswer: Record "Sychometric Question Answer";
    begin
        SychometricQuestionAnswer.Reset();
        SychometricQuestionAnswer.SetRange(Question, Question);
        if SychometricQuestionAnswer.FindLast() then
            "Line Answer No." := SychometricQuestionAnswer."Line Answer No." + 1
        else
            "Line Answer No." := 1;
    end;

}
