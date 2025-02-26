page 52203464 "Bonus Rates"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Bonus Rates";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Period Sequence"; rec.Period)
                {
                    Applicationarea = all;
                }
                field(Multiplier; rec.Multiplier)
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

