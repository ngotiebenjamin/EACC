page 52203871 Titles
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = Title;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Title"; Rec.Title)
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

