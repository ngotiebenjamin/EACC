page 52203753 "OverView Manager Comments"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Overview Manager Comments";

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

