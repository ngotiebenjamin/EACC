page 52203863 "Succession Evaluation List"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Succession Evaluation";
    SourceTableView = WHERE("Candidate Status" = CONST("In Progress"));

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

                    HrSuccessionPlanning.IanSubmitSuccessionPlanningCandidate(Rec."Evaluation No", Rec."Employee No");
                    Message('Successfuly submited');
                    CurrPage.Close;
                end;
            }
        }
    }
}

