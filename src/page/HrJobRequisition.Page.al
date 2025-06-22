page 52203592 "Hr Job Requisition"
{
    CardPageID = "Hr Job Requisition Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Job Requisition";
    SourceTableView = WHERE(Status = CONST(New));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Requisition No"; Rec."Requisition No")
                {
                    Applicationarea = all;
                }
                field("Reference No";Rec."Reference No")
                {
                    Applicationarea = all;
                }
                field("Job Id"; Rec."Job Id")
                {
                    Applicationarea = all;
                }
                
                field("Job Description"; Rec."Job Description")
                {
                    Applicationarea = all;
                }
                 field(Position;Rec.Position)
                {
                    Applicationarea = all;
                }
                field("Occupied Position"; Rec."Occupied Position")
                {
                    Applicationarea = all;
                }
                field("No Posts"; Rec."No Posts")
                {
                    Applicationarea = all;
                }
                field("Requisition Type"; Rec."Requisition Type")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Employee No";Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Created By"; Rec."Created By")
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

