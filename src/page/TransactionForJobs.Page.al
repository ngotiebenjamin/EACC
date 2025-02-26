page 52203892 "Transaction For Jobs"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Payroll Transaction Jobs";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Job Id"; Rec."Job Id")
                {
                    Applicationarea = all;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Applicationarea = all;
                }
                field(Amount; Rec.Amount)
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

