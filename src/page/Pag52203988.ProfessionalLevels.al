page 52203988 "Professional Levels"
{
    ApplicationArea = All;
    Caption = 'Professional Levels';
    PageType = List;
    SourceTable = "Professional Level";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Level; Rec.Level)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Level field.', Comment = '%';
                }
            }
        }
    }
}
