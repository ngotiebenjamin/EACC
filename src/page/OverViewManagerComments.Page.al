page 52203753 "Supervisor[2] Comments"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Supervisor[2] Comments";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Comments"; Rec.Comments)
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

