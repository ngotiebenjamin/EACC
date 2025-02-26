page 52203498 "CPD Committee"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "CPD Committee";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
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

