page 52203856 "Sub-Counties"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Sub-Counties";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("County"; Rec.County)
                {
                    Applicationarea = all;
                }
                field("Sub-County"; Rec."Sub-County")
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

