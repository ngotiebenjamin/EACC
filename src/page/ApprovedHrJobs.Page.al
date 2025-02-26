page 52203447 "Approved Hr Jobs"
{
    CardPageID = "Hr Jobs Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "HR Jobs";
    SourceTableView = WHERE(Status = CONST(Approved));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Job ID"; Rec."Job ID")
                {
                    Applicationarea = all;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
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

