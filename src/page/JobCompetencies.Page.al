page 52203660 "Job Competencies"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Hr Job Competencies";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Job ID"; Rec."Job ID")
                {
                    Applicationarea = all;
                }
                field("Responsibility Description"; Rec."Competence Description")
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

