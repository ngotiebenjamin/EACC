page 52203757 "PAYE Matrix"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Payroll PAYE";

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
                field("PAYE Tier"; Rec."PAYE Tier")
                {
                    Applicationarea = all;
                }
                field(Rate; Rec.Rate)
                {
                    Applicationarea = all;
                }
                field("Tax Code"; Rec."Tax Code")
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

