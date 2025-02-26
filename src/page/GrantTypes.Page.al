page 52203579 "Grant Types"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Grant Types";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Grant Types"; Rec."Grant Types")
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

