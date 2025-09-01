page 52203793 "Pregfered Sectors"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Prefered Sector";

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

