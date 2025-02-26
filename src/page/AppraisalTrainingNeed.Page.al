page 52203444 "Appraisal Training Need"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Appraisal Training Needs";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Need Description"; Rec."Need Description")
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

