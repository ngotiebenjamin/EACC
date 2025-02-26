page 52203635 "Induction Questions"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Induction Questions";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Choices)
            {
                Image = CheckList;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Induction Question Answers";
                RunPageLink = "Question Line No" = FIELD("Line No");
            }
        }
    }
}

