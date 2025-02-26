page 52203716 "Nature of Trainings"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Nature of Trainings";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Nature"; Rec.Nature)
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

