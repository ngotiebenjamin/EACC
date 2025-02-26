page 52203656 "Job Applicant Relatives"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Applicant Relatives";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Applicant No"; Rec."Applicant No")
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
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

