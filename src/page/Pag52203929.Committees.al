page 52203929 Committees
{
    ApplicationArea = All;
    Caption = 'Committees';
    PageType = List;
    CardPageId = Committee;
    SourceTable = "Committee Header";
    Editable = false;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("No. of Members"; Rec."No. of Members")
                {
                    ToolTip = 'Specifies the value of the No. of Members field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Role; Rec.Role)
                {
                    ToolTip = 'Specifies the value of the Role field.', Comment = '%';
                    ApplicationArea = All;
                }
            }
        }
    }
}
