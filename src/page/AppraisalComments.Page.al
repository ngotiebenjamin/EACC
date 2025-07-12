page 52203753 "Appraisal Comments"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Appraisal Comment";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Comments"; Rec.Comments)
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

