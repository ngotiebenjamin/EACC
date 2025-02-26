page 52203865 "Succession List"
{
    CardPageID = "Job Succession Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Job Succession Header";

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
                field("Succession Calender"; Rec."Succession Calender")
                {
                    Applicationarea = all;
                }
                field("Job Code"; Rec."Job Code")
                {
                    Applicationarea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Applicationarea = all;
                }
                field("Job Purpose"; Rec."Job Purpose")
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

