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
                field("Reporting to Description";Rec."Reporting to Description")
                {
                    Applicationarea = all;
                    Caption = 'Reporting to';
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Occupied Positions"; Rec."Occupied Positions")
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

