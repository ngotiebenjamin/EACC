page 52203833 "Shortlist Acceptance Entries"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Shortlist Acceptance Entries";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Shortlist No"; Rec."Shortlist No")
                {
                    Applicationarea = all;
                }
                field("Applicant No"; Rec."Applicant No")
                {
                    Applicationarea = all;
                }
                field("Profile No"; Rec."Profile No")
                {
                    Applicationarea = all;
                }
                field("Member No"; Rec."Member No")
                {
                    Applicationarea = all;
                }
                field("Member Name"; Rec."Member Name")
                {
                    Applicationarea = all;
                }
                field("Applicant Name"; Rec."Applicant Name")
                {
                    Applicationarea = all;
                }
                field("Position Description"; Rec."Position Description")
                {
                    Applicationarea = all;
                }
                field(Agree; Rec.Agree)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(ShortList)
            {
                Image = SelectEntries;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to shortlist the candidate?') then
                        exit;

                    JobAplicationManagement.IanShortListEntry(Rec."Applicant No", Rec."Member No", '');
                end;
            }
            action(Reject)
            {
                Image = Reject;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to reject the candidate?') then
                        exit;

                    JobAplicationManagement.IanRejectListEntry(Rec."Applicant No", Rec."Member No", 'Comment');
                end;
            }
            action(Submit)
            {
                Image = SuggestBin;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to reject the candidate?') then
                        exit;

                    JobAplicationManagement.IanSubmitAssesment(Rec."Shortlist No", Rec."Member No");
                end;
            }
        }
    }

    var
        JobAplicationManagement: Codeunit "Job Application Management";
}

