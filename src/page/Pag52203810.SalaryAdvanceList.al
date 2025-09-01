page 52203810 "Salary Advance List"
{
    CardPageID = "Salary Advance Card";
    DeleteAllowed = true;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Request Header";
    SourceTableView = WHERE("Request Type" = CONST("Salary Advance"),
                            Posted = CONST(false));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    Applicationarea = all;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Purpose Code"; Rec."Purpose Code")
                {
                    Applicationarea = all;
                }
                field("Amount Requested"; Rec."Amount Requested")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Created On"; Rec."Created On")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }

    var
        Text0001: Label 'Self,Other';
        UserSetup: Record "User Setup";
}

