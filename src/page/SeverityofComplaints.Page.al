page 52203824 "Severity of Complaints"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Severity of Complaint";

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

