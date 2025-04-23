page 52203804 "Salary Adv Repayment Schedule"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Salary Advance Rep. Schedule";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Repayment Amount"; Rec."Repayment Amount")
                {
                    Applicationarea = all;
                }
                field("Paid"; Rec.Paid)
                {
                    Applicationarea = all;
                }
                field("Month"; Rec.Month)
                {
                    Applicationarea = all;
                }
                field("Year"; Rec.Year)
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

