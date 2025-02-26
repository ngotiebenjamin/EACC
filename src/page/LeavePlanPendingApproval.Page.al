page 52203683 "Leave Plan Pending Approval"
{
    CardPageID = "Leave Plan Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Leave Plan";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Plan No."; Rec."Plan No.")
                {
                    ApplicationArea = all;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = all;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = all;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = all;
                }
                field("Leave Calender Code"; Rec."Leave Calender Code")
                {
                    ApplicationArea = all;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }
}

