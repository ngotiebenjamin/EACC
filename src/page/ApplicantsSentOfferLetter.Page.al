page 52203432 "Applicants Sent Offer Letter"
{
    CardPageID = "Job Application Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Job Applications";
    SourceTableView = WHERE("Job Application status" = CONST("Offer Letter"));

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
                field("First Name"; Rec."First Name")
                {
                    Applicationarea = all;
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    Applicationarea = all;
                }
                field("Last Name"; Rec."Last Name")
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
                field(Qualifications; Rec.QualificationDetails)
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
            action("Accept Offer")
            {
                Image = Add;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Applicationarea = all;
                trigger OnAction()
                begin
                    if not Confirm('Are you sure the applicant has accepted the offer?') then
                        exit;
                    JobAplicationManagement.AcceptOfferLetter(Rec);
                        
                end;
            }
            action(Employ)
            {
                Image = Add;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Applicationarea = all;
                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to employ the selected employee?') then
                        exit;

                    CurrPage.SetSelectionFilter(JobApplications);
                    if JobApplications.FindSet then
                        repeat
                            JobAplicationManagement.IanOnCreateEmployee(JobApplications);
                        until JobApplications.Next = 0;
                end;
            }
        }
    }

    var
        JobAplicationManagement: Codeunit "Job Application Management";
        JobApplications: Record "Job Applications";
}

