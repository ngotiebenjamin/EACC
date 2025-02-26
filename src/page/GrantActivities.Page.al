page 52203577 "Grant Activities"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Grant Activities";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Grant Activity"; Rec."Grant Activity")
                {
                    Applicationarea = all;
                }
                field("Activity Name"; Rec."Activity Name")
                {
                    Applicationarea = all;
                }
                field("Blocked"; Rec.Blocked)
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

