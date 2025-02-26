page 52203445 "Approved Employee Exit"
{
    CardPageID = "Employee Exit Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Exit";
    SourceTableView = WHERE(Status = CONST(Approved));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Exit No"; Rec."Exit No")
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Date of Exit"; Rec."Date of Exit")
                {
                    Applicationarea = all;
                }
                field("Interview Conducted By"; Rec."Interview Conducted By")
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

