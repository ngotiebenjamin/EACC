page 52203948 Relevance
{
    ApplicationArea = All;
    Caption = 'Relevance';
    PageType = List;
    SourceTable = Relevance;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Relevance; Rec.Relevance)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Relevance field.', Comment = '%';
                }
            }
        }
    }
}
