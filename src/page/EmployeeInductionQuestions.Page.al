page 52203545 "Employee Induction Questions"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Employee Induction Questions";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Induction No"; Rec."Induction No")
                {
                    Visible = false;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Visible = false;
                }
                field("Line No"; Rec."Line No")
                {
                    Visible = false;
                }
                field(Question; Rec.Question)
                {
                    Applicationarea = all;
                }
                field(Answer; Rec.Answer)
                {
                    Applicationarea = all;
                }
                field(Mark; Rec.Mark)
                {
                    Applicationarea = all;
                }
                field("Question Line No"; Rec."Question Line No")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

