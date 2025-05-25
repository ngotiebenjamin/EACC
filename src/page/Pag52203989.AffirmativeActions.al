page 52203989 "Affirmative Actions"
{
    ApplicationArea = All;
    Caption = 'Affirmative Actions';
    PageType = List;
    SourceTable = "Affirmative Action";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Affirmative Action"; Rec."Affirmative Action")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Affirmative Action field.', Comment = '%';
                }
                field("Type"; Rec."Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Type field.', Comment = '%';
                }
            }
        }
    }
}
