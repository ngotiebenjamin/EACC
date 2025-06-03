page 52203655 "Job Application Referees"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Job Application Referees";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Application No"; Rec."Application No")
                {
                    Applicationarea = all;
                }
                field("Job Applicant No"; Rec."Job Applicant No")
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
                field(Instituition; Rec.Instituition)
                {
                    Applicationarea = all;
                }
                field(Position; Rec.Position)
                {
                    Applicationarea = all;
                }
                field(Email; Rec.Email)
                {
                    Applicationarea = all;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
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

