page 52203886 "Training Recomendations"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Training Recomendation";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Recomendation; Rec.Recomendation)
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

