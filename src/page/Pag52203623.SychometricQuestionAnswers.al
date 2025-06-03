page 52203623 "Sychometric Question Answers"
{
    ApplicationArea = All;
    Caption = 'Sychometric Question Answers';
    PageType = List;
    SourceTable = "Sychometric Question Answer";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Answer; Rec.Answer)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Answer field.', Comment = '%';
                }
                field(Question; Rec.Question)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Question field.', Comment = '%';
                }
                field("Line Answer No.";Rec."Line Answer No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Line Answer No. field.', Comment = '%';
                }
            }
        }
    }
}
