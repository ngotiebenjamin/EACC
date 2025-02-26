page 52203627 "Induction Calender"
{
    CardPageID = "Induction Calender Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Induction Calender";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Calender Code"; Rec."Calender Code")
                {
                    Applicationarea = all;
                }
                field("Calender Description"; Rec."Calender Description")
                {
                    Applicationarea = all;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Applicationarea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    Applicationarea = all;
                }
                field("Period Sequence"; Rec."Period Sequence")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }
}

