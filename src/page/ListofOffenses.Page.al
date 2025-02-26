page 52203699 "List of Offenses"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "List of Offenses";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Offense"; Rec.Offense)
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

