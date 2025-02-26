page 52203748 "One Point Matrix"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "One Point Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Caption = 'Group';
                field("Employee No."; Rec."Employee No.")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Current Garde"; Rec."Current Garde")
                {
                    Applicationarea = all;
                }
                field("Expected New Grade"; Rec."Expected New Grade")
                {
                    Applicationarea = all;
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

