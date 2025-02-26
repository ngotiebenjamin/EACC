page 52203899 "Work Permit Types"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Work Permit Types";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Permit Type"; Rec."Permit Type")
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

