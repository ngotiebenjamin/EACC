page 52203634 "Induction Question Answers"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Induction Question Answers";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Question Line No"; Rec."Question Line No")
                {
                    Visible = false;
                }
                field(Answer; Rec.Answer)
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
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

