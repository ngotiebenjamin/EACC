page 52203884 "Training Need Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Training Need";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Code"; rec."Document No")
                {
                    Applicationarea = all;
                }
                field(Description; rec.Description)
                {
                    Applicationarea = all;
                }

                field("Employee Specific"; Rec."Employee Specific")
                {
                    Visible = false;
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
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Applicationarea = all;
                }
                field("From Appraisal"; Rec."From Appraisal")
                {
                    Applicationarea = all;
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Appraisal Calender"; Rec."Appraisal Calender")
                {
                    Applicationarea = all;
                    Visible = Rec."From Appraisal";
                }
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                    Applicationarea = all;
                    Visible = Rec."From Appraisal";
                }
                field(Supervisor; rec.Supervisor)
                {
                    Editable = false;
                    //Visible = Rec."From Appraisal";
                }
                field("Training Source"; Rec."Training Source")
                {
                    Applicationarea = all;
                }
                field("Training Category"; Rec."Training Category")
                {
                    Applicationarea = all;
                }
                field("Category Name"; Rec."Category Name")
                {
                    Applicationarea = all;
                }
                field("Training Title"; rec."Training Title")
                {
                    Applicationarea = all;
                    MultiLine = true;
                }
                field("Training Objective"; Rec."Training Objective")
                {
                    Applicationarea = all;
                    MultiLine = true;
                }

                field("Proposed Trainer"; Rec."Proposed Trainer")
                {
                    Applicationarea = all;
                }
                field("Trainer Name"; Rec."Trainer Name")
                {
                    Applicationarea = all;
                }
                field(Sponsorship;Rec.Sponsorship)
                {
                    Applicationarea = all;
                }
                field("Expected Start Date"; Rec."Expected Start Date")
                {
                    Applicationarea = all;
                }
                field("Expected End Date"; Rec."Expected End Date")
                {
                    Applicationarea = all;
                }
                field(Venue;Rec.Venue)
                {
                    Applicationarea = all;
                }
                field("Training Mode";Rec."Training Mode")
                {
                    ApplicationArea = Basic;
                }
                field("Status"; rec."Approval Status")
                {
                    Applicationarea = all;
                }
                field("Total Cost"; Rec."Total Cost")
                {
                    Applicationarea = all;
                    Visible = false;
                }
                field("Supervisor Comment"; Rec."Supervisor Comment")
                {
                    Applicationarea = all;
                    MultiLine = true;
                }
                field("HR Comment"; Rec."HR Comment")
                {
                    Applicationarea = all;
                    MultiLine = true;
                }

            }
            part("Training Need Cost"; "Training Need Cost")
            {
                ApplicationArea = all;
                Caption = 'Cost Breakdown';
                SubPageLink = "Need No." = field("Document No"), "Need Type" = const(Individual);
                UpdatePropagation = Both;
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
                Visible = ApproveVisible;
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
                Visible = RejectVisible;
                 Promoted = true;
                PromotedCategory = Process;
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

    trigger OnOpenPage()
    begin
        SetControlVisibility();
    end;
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
            SendApprovalVisible := true;
        if Rec.Status = Rec.Status::"Pending Approval" then begin
            ApproveVisible := true;
            RejectVisible := true;
        end;
        if Rec.Status = Rec.Status::Approved then begin
           CurrPage.Editable(false);
        end;
    end;
}

