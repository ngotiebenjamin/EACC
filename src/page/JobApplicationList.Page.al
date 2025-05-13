page 52203659 "Job Application List"
{
    CardPageID = "Job Application Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Job Applications";
    SourceTableView = WHERE("Job Application status" = filter(Application|Submited));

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
                field("E-Mail";Rec."E-Mail")
                {
                    Applicationarea = all;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Applicationarea = all;
                }
                field("Profile No"; Rec."Profile No")
                {
                    Applicationarea = all;
                }
                field("Job Application status"; Rec."Job Application status")
                {
                    Applicationarea = all;
                }
                field(Qualifications; QualificationDetails)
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
            action(Experience)
            {
                Image = Add;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Job Applicant Work Exp.";
                RunPageLink = "Job Application No" = FIELD("No.");
            }
        }
    }

    var
        QualificationDetails: Text;
}

