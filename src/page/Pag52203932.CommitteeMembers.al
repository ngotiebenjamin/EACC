page 52203932 "Committee Members"
{
    ApplicationArea = All;
    Caption = 'Committee Members';
    PageType = ListPart;
    SourceTable = "Committee Members";
    
    layout
    {
        area(Content)
        {
            field("No. of Members";Rec."No. of Members")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the No. of Members field.', Comment = '%';
            }
            repeater(General)
            {
                field("Member No."; Rec."Member No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Member No. field.', Comment = '%';
                }
                field("Member Name"; Rec."Member Name")
                {
                    Editable =false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Member Name field.', Comment = '%';
                }
                 field(Designation; Rec.Designation)
                {
                    Editable =false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Designation field.', Comment = '%';
                }
                field(Role; Rec.Role)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Role field.', Comment = '%';
                }
               
            }
        }
    }
}
