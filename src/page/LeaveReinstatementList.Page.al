page 52203690 "Leave Reinstatement List"
{
    CardPageID = "Leave Reinstatement Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "leave Application";
    SourceTableView = WHERE("Nature of Application" = CONST("Leave Reinstatement"));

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
                field("Application No"; Rec."Application No")
                {
                    Applicationarea = all;
                }
                field("Leave Status"; Rec."Leave Status")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Application Date"; Rec."Application Date")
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

