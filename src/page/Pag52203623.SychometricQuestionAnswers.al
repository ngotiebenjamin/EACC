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
                    ToolTip = 'Specifies the value of the Answer field.', Comment = '%';
                }
            }
        }
    }
}
