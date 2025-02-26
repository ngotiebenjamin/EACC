page 52203636 "Induction Rejection Comments"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Induction Rejection Comments";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No"; Rec."Entry No")
                {
                    Applicationarea = all;
                }
                field("HOD No"; Rec."HOD No")
                {
                    Applicationarea = all;
                }
                field("HOD Name"; Rec."HOD Name")
                {
                    Applicationarea = all;
                }
                field("Rejection Comments"; Rec."Rejection Comments")
                {
                    Applicationarea = all;
                }
                field("Section"; Rec.Section)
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

