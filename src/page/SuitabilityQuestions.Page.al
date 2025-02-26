page 52203867 "Suitability Questions"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Sutability Questions";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Question"; Rec.Question)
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

