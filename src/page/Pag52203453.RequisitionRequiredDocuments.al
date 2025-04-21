page 52203453 "Requisition Required Documents"
{
    ApplicationArea = All;
    Caption = 'Requisition Required Documents';
    PageType = ListPart;
    SourceTable = "Requisition Required Documents";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Requisition No."; Rec."Requisition No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Requisition No. field.', Comment = '%';
                }
                field(Document; Rec.Document)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document field.', Comment = '%';
                }
            }
        }
    }
}
