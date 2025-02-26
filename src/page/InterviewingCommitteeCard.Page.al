page 52203642 "Interviewing Committee Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Interviewing Committee";

    layout
    {
        area(content)
        {
            group(General)
            {
                field(No; Rec.No)
                {
                    Applicationarea = all;
                }
                field("Requisition No"; Rec."Requisition No")
                {
                    Applicationarea = all;
                }
                field("Job Code"; Rec."Job Code")
                {
                    Applicationarea = all;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Applicationarea = all;
                }
                field("Requisition Purpose"; Rec."Requisition Purpose")
                {
                    Applicationarea = all;
                }
            }
            part(Control8; "Interviewing Committee Members")
            {
                SubPageLink = "Interview No" = FIELD(No);
            }
            part(Control12; "Requisition Questions")
            {
                SubPageLink = "Requisition No" = FIELD("Requisition No");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Generate Entries")
            {
                Image = CreateInteraction;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to generate entries') then
                        exit;

                    JobAplicationManagement.IanGenerateInterviewListEntry(Rec);
                end;
            }
            action("Calculate Score")
            {
                Image = Calculate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to calculate the scores?') then
                        exit;

                    JobAplicationManagement.IanCalculateScores(Rec);
                end;
            }
            action("Copy From Shortlist")
            {
                Image = Copy;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to copy') then
                        exit;
                    JobAplicationManagement.IanCopyCommittee(Rec."Requisition No", Rec.No);
                    Message('Done');
                end;
            }
        }
    }

    var
        JobAplicationManagement: Codeunit "Job Application Management";
}

