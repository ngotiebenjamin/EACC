page 52203895 "Type Of Support"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Type Of Support";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Support; Rec.Support)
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

