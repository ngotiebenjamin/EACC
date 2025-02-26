page 52203600 "Hr Languages"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Hr Languages";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Languages"; Rec.Languages)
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

