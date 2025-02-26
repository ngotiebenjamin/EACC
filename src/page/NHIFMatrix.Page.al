page 52203739 "NHIF Matrix"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Payroll NHIF";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Tier Code"; Rec."Tier Code")
                {
                    Applicationarea = all;
                }
                field("NHIF Tier"; Rec."NHIF Tier")
                {
                    Applicationarea = all;
                }
                field(Amount; Rec.Amount)
                {
                    Applicationarea = all;
                }
                field("Lower Limit"; Rec."Lower Limit")
                {
                    Applicationarea = all;
                }
                field("Upper Limit"; Rec."Upper Limit")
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

