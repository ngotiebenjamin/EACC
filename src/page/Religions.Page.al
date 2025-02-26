page 52203803 Religions
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = Religions;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Religion"; Rec.Religion)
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

