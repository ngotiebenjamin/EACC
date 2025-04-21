page 52203756 "Req Sychometric Questions"
{
    ApplicationArea = All;
    Caption = 'Req Sychometric Questions';
    PageType = ListPart;
    SourceTable = "Req Sychometric Question";
    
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
                field(Question; Rec.Question)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Question field.', Comment = '%';
                }
            }
        }
    }
}
