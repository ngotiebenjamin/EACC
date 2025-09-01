page 52203995 "Recruitment Documents"
{
    ApplicationArea = All;
    Caption = 'Recruitment Documents';
    PageType = List;
    SourceTable = "Recruitment Document";
    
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
                field(Mandatory;Rec.Mandatory)
                {
                    ApplicationArea = All;
                }
                field(Active; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Active field.', Comment = '%';
                }
            }
        }
    }
}
