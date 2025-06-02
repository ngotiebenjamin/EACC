page 52203640 "Interview Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Job Interview";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Interview No"; Rec."Interview No")
                {
                    Applicationarea = all;
                }
                field("Venue Type";Rec."Interview Venue Type")
                {
                   Applicationarea = all; 
                }
                field("Interview Venue"; Rec."Interview Venue")
                {
                    Applicationarea = all;
                }
                field(Source; Rec.Source)
                {
                    Applicationarea = all;
                }
                field("Requisition No"; Rec."Requisition No")
                {
                    Applicationarea = all;
                }
               field("Start Date";Rec."Start Date")
                {
                    Applicationarea = all;
                }
                field("To Date";Rec."End Date")
                {
                    Applicationarea = all;
                }
                field("Job Purpose"; Rec."Job Purpose")
                {
                    Applicationarea = all;
                }
                field("Job description"; Rec."Job description")
                {
                    Applicationarea = all;
                }
                field("Interview Duration";Rec."Interview Duration")
                {
                    Applicationarea = all;
                }
                field("Interview Start Time"; Rec."Interview Start Time")
                {
                    Applicationarea = all;
                }
                field("Interview End Time"; Rec."Interview End Time")
                {
                    Applicationarea = all;
                }
                field("Interview Breaks"; Rec."Interview Breaks")
                {
                    Applicationarea = all;
                }
            }
            part(Control10; "Applicants To Invite")
            {
                Editable = true;
                SubPageLink = "Interview No" = FIELD("Interview No");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Send Interview Invitations")
            {
                Image = SendMail;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    //TESTFIELD("Invitation Sent",FALSE);
                    if not Confirm('Are you sure you want to send interview invitations to the listed candidates') then
                        exit;
                        if Rec."Interview Venue Type" = Rec."Interview Venue Type"::" " then
                        Error('Please select the type of venue');
                        Rec.TestField("Interview Venue");

                    ApplicantsToInviteForInt.Reset();
                    ApplicantsToInviteForInt.SetRange("Interview No", Rec."Interview No");
                    if ApplicantsToInviteForInt.FindSet then begin
                        repeat
                            HrJobApplication.Reset();
                            HrJobApplication.SetRange("No.", ApplicantsToInviteForInt."Job Application No");
                            if HrJobApplication.FindFirst() then begin
                                JobAplicationManagement.IanOnSendInterviewInvitation(Rec, HrJobApplication, ApplicantsToInviteForInt);
                            end;
                        until ApplicantsToInviteForInt.Next = 0;
                    end;


                    Rec."Invitation Sent" := true;
                    if Rec.Modify then
                        Message('Invitation sent');
                    CurrPage.Close();
                end;
            }
            action("Suggest Candidates")
            {
                Image = Suggest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to suggest candidates for this interview?') then
                        exit;

                    Shortlisting.SuggestCandidates(Rec."Requisition No");
                end;
            }
            action("Generate Schedule")
            {
                Image = Create;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to generate schedule for this interview?') then
                        exit;

                    Shortlisting.GenerateInterviewSchedule(Rec."Interview No");
                end;
            }
        }
    }

    var
        JobAplicationManagement: Codeunit "Job Application Management";
        HrJobApplication: Record "Job Applications";
        ApplicantsToInviteForInt: Record "Applicants To Invite For Int.";
        Shortlisting: Codeunit "Shortlisting Management";
}

