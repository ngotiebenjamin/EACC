page 52203953 "Training Cost Setup"
{
    ApplicationArea = All;
    Caption = 'Training Cost Setup';
    PageType = List;
    SourceTable = "Training Cost Setup";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Sponsorship; Rec.Sponsorship)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sponsorship field.', Comment = '%';
                }
                field(Cost; Rec.Cost)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Cost field.', Comment = '%';
                }
            }
        }
    }
}
