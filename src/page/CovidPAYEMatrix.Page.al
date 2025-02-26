page 52203497 "Covid PAYE Matrix"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Covid PAYE Matrix";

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
                field("Rate"; Rec.Rate)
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

