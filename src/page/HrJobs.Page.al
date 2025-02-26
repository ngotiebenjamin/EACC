page 52203596 "Hr Jobs"
{
    CardPageID = "Hr Jobs Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "HR Jobs";
    SourceTableView = WHERE(Status = CONST(New));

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
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Occupied Positions"; Rec."Occupied Positions")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    DrillDownPageID = "Dimension Value List";
                    LookupPageID = "Dimension Value List";
                }
                field("Supervisor/Manager"; Rec."Supervisor/Manager")
                {
                    Applicationarea = all;
                }
                field("Supervisor Name"; Rec."Supervisor Name")
                {
                    Applicationarea = all;
                }
                field(Sequence; Rec.Sequence)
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

