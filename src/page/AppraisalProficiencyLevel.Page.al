page 52203441 "Appraisal Proficiency Level"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Appraisal Proficiency Levels";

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
                field(Level; rec.Level)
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

