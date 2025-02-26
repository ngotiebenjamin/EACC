page 52203570 "Experience Sector"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Experience Sector";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Sector"; rec.Sector)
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

