page 52203657 "Job Applicant Work Exp."
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Job Applicant Work Experience";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Job Application No"; Rec."Job Application No")
                {
                    Applicationarea = all;
                }
                field(Sector; Rec.Sector)
                {
                    Applicationarea = all;
                }
                field(Position; Rec.Position)
                {
                    Applicationarea = all;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Applicationarea = all;
                }
                field(Institution; Rec.Institution)
                {
                    Applicationarea = all;
                }
                field("Job Responsibility"; Rec."Job Responsibility")
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Applicationarea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    Applicationarea = all;
                }
                field("Currently Working Here"; Rec."Currently Working Here")
                {
                    Applicationarea = all;
                }
                field("Allowed To Contact Employer"; Rec."Allowed To Contact Employer")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }
}

