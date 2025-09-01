page 52203628 "Induction Calender Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Induction Calender";

    layout
    {
        area(content)
        {
            group(General)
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
            part(Control8; "Induction Calender Periods")
            {
                SubPageLink = "Calender Code" = FIELD("Calender Code");
            }
        }
    }

    actions
    {
    }
}

