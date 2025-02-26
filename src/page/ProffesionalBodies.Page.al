page 52203796 "Proffesional Bodies"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Professional Bodies";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; rec.Code)
                {
                    Applicationarea = all;
                }
                field("Name"; rec.Name)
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

