page 52203885 "Training Needs"
{
    CardPageID = "Training Need Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Training Need";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec."Document No")
                {
                    Applicationarea = all;
                }
                field(Description; Rec.Description)
                {
                    Applicationarea = all;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                }
                field("Created By"; Rec."Created By")
                {
                    Editable = false;
                }
                field("Created On"; Rec."Created On")
                {
                    Editable = false;
                }
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                    Applicationarea = all;
                }
                field(Supervisor; Rec.Supervisor)
                {
                    Applicationarea = all;
                }
                field("Proposed Trainer"; Rec."Proposed Trainer")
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
                field(Status; Rec.Status)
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
            action(Approve)
            {
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to approve the selected trainings') then
                        exit;


                    CurrPage.SetSelectionFilter(TrainingNeeds);
                    repeat
                        rec.Status := rec.Status::Approved;
                        rec.Modify;
                    until TrainingNeeds.Next = 0;
                    Message('Done');
                end;
            }
            action(Apply)
            {
                Image = Apply;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to apply') then
                        exit;

                    Message('Training no %1 has been generated ', HrTrainingManagement.IanMakeTrainingApplicationFromNeed(Rec."Document No"));
                end;
            }
        }
    }

    var
        TrainingNeeds: Record "Training Need";
        HrTrainingManagement: Codeunit "Hr Training Management";
}

