page 52203915 "Training Need Categories"
{
    ApplicationArea = All;
    Caption = 'Training Need Categories';
    PageType = List;
    SourceTable = "Training Need Category";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Category; Rec.Category)
                {
                    ToolTip = 'Specifies the value of the Category field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                    ApplicationArea = All;
                }
            }
        }
    }
}
