page 52203836 "Shortlisting Committee Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "ShortListing Committee";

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
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Pass Mark"; Rec."Pass Mark")
                {
                    Applicationarea = all;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Applicationarea = all;
                }
                field("ShortList Period"; Rec."ShortList Period")
                {
                    Applicationarea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    Applicationarea = all;
                }
            }
            part(Control8; "Shortlisting Committee Members")
            {
                SubPageLink = "ShortList No" = FIELD(No);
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

                    JobAplicationManagement.IanGenerateShortListEntry(Rec);
                end;
            }
            action(Close)
            {
                Image = Close;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to close the shortlisting process?') then
                        exit;
                    JobAplicationManagement.IanCloseShortlistProcess(Rec);
                end;
            }
            action(Reopen)
            {
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to reopen the shortlisting process?') then
                        exit;
                end;
            }
        }
    }

    var
        JobAplicationManagement: Codeunit "Job Application Management";
}

