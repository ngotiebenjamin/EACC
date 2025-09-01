page 52203700 "List of Schools"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "List Of Schools";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Institution"; Rec.Institution)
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

