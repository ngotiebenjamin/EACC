page 52203998 "Due Diligence Criteria"
{
    ApplicationArea = All;
    Caption = 'Due Diligence Criteria';
    PageType = ListPart;
    SourceTable = "Due Diligence Criteria";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Criteria; Rec.Criteria)
                {
                    ApplicationArea = All;  
                    ToolTip = 'Specifies the value of the Criteria field.', Comment = '%';
                }
            }
        }
    }
}
