page 52203510 "Education Level"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Education Level";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Level; rec.Level)
                {
                    Applicationarea = all;
                }
                field(Sequence; rec.Sequence)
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

