page 52203868 "Supervisor List"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Grant Approvers";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Emp No"; Rec."Emp No")
                {
                    Applicationarea = all;
                }
                field(Level; Rec.Level)
                {
                    Applicationarea = all;
                }
                field("Admin"; Rec.Admin)
                {
                    Applicationarea = all;
                }
                field("Admin Name"; Rec."Admin Name")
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

