page 52203825 "Severity of Offenses"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Severity of Offenses";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Severity"; rec.Severity)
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

