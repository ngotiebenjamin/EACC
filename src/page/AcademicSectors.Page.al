page 52203424 "Academic Sectors"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Academic Sectors";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Sector"; Rec.Sector)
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

