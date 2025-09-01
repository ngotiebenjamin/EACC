page 52203906 "Shortlist Comments"
{
    ApplicationArea = All;
    Caption = 'Shortlist Comments';
    PageType = List;
    SourceTable = "Shortlist Comment";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Comment; Rec.Comment)
                {
                    ToolTip = 'Specifies the value of the Comment field.', Comment = '%';
                }
            }
        }
    }
}
