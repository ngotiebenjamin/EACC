page 52204009 "Closed Hr Job Requisition"
{
    ApplicationArea = All;
    Caption = 'Closed Hr Job Requisition';
    SourceTable = "Job Requisition";
    SourceTableView = WHERE(Status = CONST(Closed));
    PageType = List;
    DeleteAllowed = false;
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
                field("Role Description";Rec."Role Description")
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
                field("Employment Type"; Rec."Employment Type")
                {
                    Applicationarea = all;
                }
                field("Contract Period"; Rec."Contract Period")
                {
                    Applicationarea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    Applicationarea = all;
                }
                field(Closed; Rec.Closed)
                {
                    Applicationarea = all;
                }
                 field("Created By";Rec."Created By")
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

