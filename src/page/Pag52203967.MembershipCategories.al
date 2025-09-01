page 52203967 "Membership Categories"
{
    ApplicationArea = All;
    Caption = 'Membership Categories';
    PageType = List;
    SourceTable = "Membership Category";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Category; Rec.Category)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Category field.', Comment = '%';
                }
            }
        }
    }
}
