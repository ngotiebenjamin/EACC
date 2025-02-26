page 52203692 "Leave Staging Area"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Leave Staging Area";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Applicationarea = all;
                }
                field("Days"; Rec.Days)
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

