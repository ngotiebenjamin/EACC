page 52203452 "Document Types"
{
    ApplicationArea = All;
    Caption = 'Document Types';
    PageType = List;
    SourceTable = "Document Types";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Document; Rec.Document)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document field.', Comment = '%';
                }
            }
        }
    }
}
