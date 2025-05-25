page 52203992 "Professional Certificates"
{
    ApplicationArea = All;
    Caption = 'Professional Certificates';
    PageType = List;
    SourceTable = "Professional Certificate";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Level; Rec.Level)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Level field.', Comment = '%';
                }
                field(Certificate; Rec.Certificate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Certificate field.', Comment = '%';
                }
            }
        }
    }
}
