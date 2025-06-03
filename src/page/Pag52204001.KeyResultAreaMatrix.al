page 52204001 "Key Result Area Matrix"
{
    ApplicationArea = All;
    Caption = 'Key Result Area Matrix';
    PageType = Card;
    
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(DirectorateCode; DirectorateCode)
                {
                    ApplicationArea = All;
                    Caption = 'Directorate Code';
                    ToolTip = 'Specifies the code of the directorate.';
                    Editable = false;
                }
                
            }
        }
    }
    var
    DirectorateCode: Code[20];
}
