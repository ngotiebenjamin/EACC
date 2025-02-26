page 52203626 "Income/Deduction Configuarion"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Income/Deduction Configuration";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Transaction Code"; Rec."Transaction Code")
                {
                    Applicationarea = all;
                }
                field("Transaction Description"; Rec."Transaction Description")
                {
                    Applicationarea = all;
                }
                field(Amount; Rec.Amount)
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

