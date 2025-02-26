page 52203838 "Shortlist Member Entries"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Shortlist Member Entries";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Shortlist No"; Rec."Shortlist No")
                {
                    Visible = false;
                }
                field("Applicant No"; Rec."Applicant No")
                {
                    Visible = false;
                }
                field("Profile No"; Rec."Profile No")
                {
                    Visible = false;
                }
                field("Member No"; Rec."Member No")
                {
                    Visible = false;
                }
                field("Member Name"; Rec."Member Name")
                {
                    Visible = true;
                }
                field("Applicant Name"; Rec."Applicant Name")
                {
                    Editable = false;
                }
                field("Position Description"; Rec."Position Description")
                {
                    Visible = false;
                }
                field(Status; Rec.Status)
                {
                    //Editable = false;
                }
                field(Preference; Rec.Preference)
                {
                    Applicationarea = all;
                }
                field("Rejection Comments"; Rec."Rejection Comments")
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

                JobAplicationManagement.IanShortListEntry(Rec."Applicant No",Rec."Member No",Rec.Preference);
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
                    if not Confirm('Are you sure you want to Submit the candidate?') then
                        exit;

                    JobAplicationManagement.IanSubmitAssesment(Rec."Shortlist No", Rec."Member No");
                end;
            }
        }
    }

    var
        JobAplicationManagement: Codeunit "Job Application Management";
}

