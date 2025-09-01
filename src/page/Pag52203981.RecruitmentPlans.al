page 52204403 "Recruitment Plans"
{
    ApplicationArea = All;
    Caption = 'Recruitment Plans';
    PageType = List;
    SourceTable = "Recruitment Plan";
    CardPageId = "Recruitment Plan";
    DeleteAllowed = false;
     Editable = false;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Budget Code"; Rec."Budget Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Budget Code field.', Comment = '%';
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
