page 52203430 "Aplcts Invited For Interview"
{
    CardPageID = "Job Application Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Job Applications";
    SourceTableView = WHERE("Job Application status" = CONST(Interview));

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
                field(Score; rec.Score)
                {
                    Applicationarea = all;
                }
                field(Preference; rec.Preference)
                {
                    Applicationarea = all;
                }
                field(Qualifications; rec.QualificationDetails)
                {
                    Applicationarea = all;
                }
                field("Referee Response"; Rec."Referee Response")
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
            action("Send Regret Letter")
            {
                Image = SendAsPDF;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Applicationarea = all;
                trigger OnAction()
                begin
                 //   InterviewPreference.Get(rec.Preference);
                    //InterviewPreference.TESTFIELD("Send Regret Letter");
                    if not Confirm('Are you sure you want to send an regret letter to the selected applicant?') then
                        exit;
                    if not InterviewPreference."Send Regret Letter" then
                        JobAplicationManagement.IanSendPoliteRejectionToUnsuccessfulApplicant(Rec)
                    else
                        JobAplicationManagement.IanOnSendRegretLetter(Rec);
                end;
            }
            action("Send Offer Letter")
            {
                Image = SendAsPDF;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Applicationarea = all;
                trigger OnAction()
                var
                    Text00001: Label 'Send Via Mail,Preview,Cancel';
                begin
                    // InterviewPreference.Get(rec.Preference);
                    // InterviewPreference.TestField("Send offer Letter");
                    // if rec."Referee Response" <> rec."Referee Response"::Positive then
                    //     Error('The referee response must be positive to send the offer letter');

                    if not Confirm('Are you sure you want to send an offer letter to the selected applicant?') then
                        exit;

                    SelectedOption := StrMenu(Text00001, 3, 'How do you wish to proceed?');
                    if SelectedOption = 2 then begin
                        JobRequisition.Get(rec."Requisition No");
                        //EmploymentContract.Get(JobRequisition."Contract Type");
                        //if EmploymentContract."Contract Type" in [EmploymentContract."Contract Type"::"Short Term"] then begin
                            // JobApplications.Reset();
                            // JobApplications.SetRange("No.", Rec."No.");
                            // REPORT.Run(Report::"Offer Letter- Short Term", true, false, JobApplications);
                       // end;
                       // if EmploymentContract."Contract Type" in [EmploymentContract."Contract Type"::"Long Term"] then begin
                            JobApplications.Reset();
                            JobApplications.SetRange("No.", Rec."No.");
                            REPORT.Run(Report::"Offer Letter", true, false, JobApplications);
                       // end;
                    end;

                    if SelectedOption = 1 then begin
                        JobAplicationManagement.IanSendOfferLetter(Rec);
                    end;

                    if SelectedOption = 3 then
                        exit;







                end;
            }
        }
    }

    var
        JobAplicationManagement: Codeunit "Job Application Management";
        JobApplications: Record "Job Applications";
        InterviewPreference: Record "Interview Preference";
        SelectedOption: Integer;
        EmploymentContract: Record "Employment Contract";
        JobRequisition: Record "Job Requisition";
}

