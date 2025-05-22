page 52203975 "Job Adverts"
{
    ApplicationArea = All;
    Caption = 'Job Adverts';
    PageType = List;
    SourceTable = "Job Advert";
    CardPageId = "Job Advert";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Advert No."; Rec."Advert No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Advert No. field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
            }
        }
    }
}
