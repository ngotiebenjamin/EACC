page 52203792 "Posted Salary Advance"
{
    CardPageID = "Salary Advance Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Request Header";
    SourceTableView = WHERE("Request Type" = CONST("Salary Advance"),
                            Status = CONST(Approved),
                            Posted = CONST(true));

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
                field(Purpose; rec.Purpose)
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

