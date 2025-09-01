page 52203701 "Long List Job Applicants"
{
    CardPageID = "Job Application Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Job Applications";
    SourceTableView = WHERE("Job Application status" = CONST("Long Listed"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    Applicationarea = all;
                }
                field("Full Name"; Rec."Full Name")
                {
                    Applicationarea = all;
                }
                field("Requisition No"; Rec."Requisition No")
                {
                    Applicationarea = all;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Applicationarea = all;
                }
                field("No of Shortlist"; Rec."No of Shortlist")
                {
                    Applicationarea = all;
                }
                field("No Of Rejection"; Rec."No Of Rejection")
                {
                    Applicationarea = all;
                }
                field(Preference; Rec.Preference)
                {
                    Applicationarea = all;
                }
                field(Qualifications; Rec.QualificationDetails)
                {
                    Applicationarea = all;
                }
                field("Shortlist Preference"; Rec."Shortlist Preference")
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
                    if not Confirm('Are you sure you want to shortlist Applicant?') then
                        exit;

                    JobAplicationManagement.IanOnShortlistCandidate(Rec);
                end;
            }
            action(Disqualify)
            {
                Image = Close;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to shortlist Applicant?') then
                        exit;

                    JobAplicationManagement.IanMarkApplicantAsNotQualified(Rec, 'Not ranked enough');
                end;
            }
        }
    }

    var
        JobAplicationManagement: Codeunit "Job Application Management";
}

