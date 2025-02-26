page 52203806 "Report Receivers"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Report Receivers";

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
                field("E-mail"; Rec."E-mail")
                {
                    Applicationarea = all;
                }
                field("Recepient Type"; Rec."Recepient Type")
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

