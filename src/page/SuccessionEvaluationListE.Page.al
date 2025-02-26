page 52203864 "Succession Evaluation List E"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Succession Evaluation";
    SourceTableView = WHERE("Candidate Status" = CONST(Submited));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Evaluation No"; Rec."Evaluation No")
                {
                    Applicationarea = all;
                }
                field("Succession No"; Rec."Succession No")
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
                field(Question; Rec.Question)
                {
                    Applicationarea = all;
                }
                field(Answer; Rec.Answer)
                {
                    Applicationarea = all;
                }
                field("Preferred Answer"; Rec."Preferred Answer")
                {
                    Applicationarea = all;
                }
                field(Comment; Rec.Comment)
                {
                    Applicationarea = all;
                }
                field(Recomendation; Rec.Recomendation)
                {
                    Applicationarea = all;
                }
                field("Candidate Status"; Rec."Candidate Status")
                {
                    Applicationarea = all;
                }
                field("Evaluator Status"; Rec."Evaluator Status")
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
            action(Submit)
            {
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    HrSuccessionPlanning: Codeunit "Hr Succession Planning";
                begin
                    if not Confirm('Are you sure you want to submit the evaluation?') then
                        exit;

                    HrSuccessionPlanning.IanSubmitSuccessionPlanningEvaluator(Rec."Succession No", rec."Employee No");
                    Message('Successfuly submited');
                    CurrPage.Close;
                end;
            }
        }
    }
}

