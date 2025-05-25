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
                field("Application No"; Rec."Application No")
                {
                    ApplicationArea = all;  
                    Editable= false;
                    trigger OnDrillDown()
                    var
                        JobApplication: Record "Job Applications";
                    begin
                        if JobApplication.Get(Rec."Application No") then begin
                            Page.Run(Page::"Job Application Card", JobApplication);
                        end else
                            Error('Job Application not found for the selected Member.');
                    end;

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
                    ApplicationArea = all;
                    trigger OnDrillDown()
                    var
                    ApplicantProfile: Record "Job Applicant Profiles";
                    begin
                        if ApplicantProfile.Get(Rec."Profile No") then begin
                            Page.Run(Page::"Job Applicant Profile Card", ApplicantProfile);
                        end else
                            Error('Job Applicant Profile not found for the selected Member.');
                    end;
                }
                field("Position Description"; Rec."Position Description")
                {
                    Visible = false;
                     ApplicationArea = all;
                }
                field(Status; Rec.Status)
                {
                    //Editable = false;
                     ApplicationArea = all;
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
            action("Applicant Profile")
            {
                ApplicationArea = All;
                Caption = 'Applicant Profile';
                Promoted = true;
                PromotedCategory = Report;
                trigger OnAction()
                var
                    ApplicantProfile: Record "Job Applicant Profiles";
                begin
                    ApplicantProfile.Reset();
                    ApplicantProfile.SetRange("No.", Rec."Profile No");
                    if ApplicantProfile.FindFirst() then begin
                      Report.Run(Report::"Applicant Profile", true, true, ApplicantProfile);
                    end else
                        Error('Applicant Profile not found for %1', Rec."Profile No");
                end;
            }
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

                JobAplicationManagement.IanShortListEntry(Rec."Application No",Rec."Member No",Rec.Preference);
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

                    JobAplicationManagement.IanRejectListEntry(Rec."Application No", Rec."Member No", 'Comment');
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

