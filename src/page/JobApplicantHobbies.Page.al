page 52203649 "Job Applicant Hobbies"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Job Applicant Hobbies";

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
                field("Hobby Code"; Rec."Hobby Code")
                {
                    Applicationarea = all;
                }
                field("Hobby Description"; Rec."Hobby Description")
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

