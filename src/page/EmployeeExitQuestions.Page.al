page 52203536 "Employee Exit Questions"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Exit Questions";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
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

