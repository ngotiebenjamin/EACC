page 52203882 "Training Costs"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Training Cost";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Description"; Rec.Description)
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

