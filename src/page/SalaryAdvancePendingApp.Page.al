page 52203811 "Salary Advance Pending App"
{
    CardPageID = "Salary Advance Card";
    DelayedInsert = false;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Request Header";
    SourceTableView = WHERE("Request Type" = CONST("Salary Advance"),
                            Status = CONST("Pending Approval"),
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
                field(Purpose; Rec.Purpose)
                {
                    Applicationarea = all;
                }
                field("Amount Requested"; Rec."Amount Requested")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin

        if StrMenu(Text0001, 1, 'Who are you requesting for?') = 1 then
            rec."Request For" := rec."Request For"::Self
        else
            rec."Request For" := rec."Request For"::Other;
    end;

    var
        Text0001: Label 'Self,Other';
}

