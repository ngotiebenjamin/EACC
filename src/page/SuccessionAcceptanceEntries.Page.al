page 52203859 "Succession Acceptance Entries"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Succession Acceptance Entries";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Succession No"; Rec."Succession No")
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
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Rejection Comments"; Rec."Rejection Comments")
                {
                    Applicationarea = all;
                }
                field("Succession Job"; Rec."Succession Job")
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

