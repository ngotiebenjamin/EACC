page 52204000 "Due Diligence Details"
{
    ApplicationArea = All;
    Caption = 'Due Diligence Details';
    PageType = List;
    SourceTable = "Due Diligence Matrix";
    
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
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;  
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }
            }
        }
    }
}
