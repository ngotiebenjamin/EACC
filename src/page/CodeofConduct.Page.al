page 52203482 "Code of Conduct"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Code of Conduct";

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
            }
        }
    }

    actions
    {
    }
}

