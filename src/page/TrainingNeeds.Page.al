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
    SourceTableView = sorting("Document No") order(descending);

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
                // field(Status; Rec.Status)
                // {
                //     Applicationarea = all;
                // }
                field(Status;Rec.Status)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Request Approval")
            {
                Applicationarea = all;
                Caption = 'Request Approval';
                Image = SendTo;
                Visible = SendApprovalVisible;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                begin
                    if Rec.Status = Rec.Status::New then begin
                        TrainingManagement.RequestTrainingNeedApproval(Rec);
                    end else
                        Message('You can only request approval for new training needs.');
                end;
            }
            action(Approve)
            {
                Applicationarea = all;
                Caption = 'Approve';
                Image = Approve;
               // Visible = ApproveVisible;
               Visible = false;
                 Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                begin
                    if Rec.Status = Rec.Status::"Pending Approval" then begin
                        TrainingManagement.ApproveTrainingNeed(Rec);
                    end else
                        Message('You can only approve training needs that are pending approval.');
                end;
            }
            action(Reject)
            {
                Applicationarea = all;
                Caption = 'Reject';
                Image = Reject;
               // Visible = RejectVisible;
                 Promoted = true;
                PromotedCategory = Process;
                Visible =false;
                trigger OnAction()
                begin
                    if Rec.Status = Rec.Status::"Pending Approval" then begin
                        TrainingManagement.RejectTrainingNeed(Rec."Document No");
                    end else
                        Message('You can only reject training needs that are pending approval.');
                end;
            }
        }
    }
    var
        TrainingManagement: Codeunit "Hr Training Management";
        SendApprovalVisible: Boolean;
        ApproveVisible: Boolean;
        RejectVisible: Boolean;

    // trigger OnOpenPage()
    // begin
    //     SetControlVisibility();
    // end;
    // trigger OnAfterGetCurrRecord()
    // begin
    //     SetControlVisibility();
    // end;
    trigger OnAfterGetRecord()
    begin
        SetControlVisibility();
    end;

    local Procedure SetControlVisibility()
    begin
        SendApprovalVisible := false;
        ApproveVisible := false;
        RejectVisible := false;

        if Rec.Status = Rec.Status::New then
            SendApprovalVisible := true
        else if Rec.Status = Rec.Status::"Pending Approval" then begin
            ApproveVisible := true;
            RejectVisible := true;
        end;
    end;
}