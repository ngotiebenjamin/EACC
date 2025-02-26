page 52203855 "Stting Locations"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Sitting Location";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Location"; Rec.Location)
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

