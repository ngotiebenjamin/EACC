page 52203674 "Leave Adjustment Matrix"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Leave Adjustment Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Caption = 'Group';
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = all;
                }
                field("Adjustment Days"; Rec."Adjustment Days")
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnDeleteRecord(): Boolean
    var
        i: Integer;
    begin
    end;
}

