page 52203473 "Clearing Staff"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Clearing Staff";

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
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field(Section; Rec.Section)
                {
                    Applicationarea = all;
                }
                field(Sequence; Rec.Sequence)
                {
                    Applicationarea = all;
                }
                field(Substitute; Rec.Substitute)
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

