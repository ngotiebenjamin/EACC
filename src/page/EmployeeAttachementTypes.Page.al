page 52203519 "Employee Attachement Types"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Attachement Types";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Name; Rec.Name)
                {
                    Applicationarea = all;
                }
                field(Description; Rec.Description)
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

