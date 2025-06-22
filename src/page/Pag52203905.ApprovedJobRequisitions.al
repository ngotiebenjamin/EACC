page 52203905 "Approved Job Requisitions"
{
    ApplicationArea = All;
    Caption = 'All Approved Job Requisitions';
    CardPageID = "Hr Job Requisition Card";
    PageType = list;
    UsageCategory = Lists;
    SourceTable = "Job Requisition";
    SourceTableView = WHERE(Status = filter(Advertised|Approved|"Non Responsive"|Closed));
    Editable = false;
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


