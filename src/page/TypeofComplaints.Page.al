page 52203894 "Type of Complaints"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Type of Complaint";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Complaint"; Rec.Complaint)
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

