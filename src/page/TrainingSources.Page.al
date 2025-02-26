page 52203889 "Training Sources"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Training Sources";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Source"; rec.Source)
                {
                    Applicationarea = all;
                }
                field("From PMS"; Rec."From PMS")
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

