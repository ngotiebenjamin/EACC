page 52203969 "Membership Bodies"
{
    ApplicationArea = All;
    Caption = 'Membership Bodies';
    PageType = List;
    SourceTable = "Membership Body";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Body; Rec.Body)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Body field.', Comment = '%';
                }
            }
        }
    }
}
