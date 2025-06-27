page 52203884 "Training Need Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Training Need";
    PromotedActionCategories = 'New,Process,Reports,Request Approval,Approval';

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
                field("Status"; rec.Status)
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
          area(factboxes)
        {
            
            part(Attachments; "Document Attachment Factbox")
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                SubPageLink = "Table ID" = CONST(Database::"Training Need"),
                "Document Type" = CONST("Training Need"),
                              "No." = FIELD("Document No");
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = all;
              
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = all;
                Visible = true;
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
                var

                begin
                    if Rec.Status = Rec.Status::New then begin
                    TrainingManagement.RequestTrainingNeedApproval(Rec);
                        // IF ApprovalsMgmtExt.CheckTrainingNeedApprovalsWorkflowEnabled(Rec) then
                        // ApprovalsMgmtExt.OnSendTrainingNeedForApproval(Rec);
                    end else
                        Message('You can only request approval for new training needs.');
                end;
            }
            action("Cancel Approval Request")
            {
                Applicationarea = all;
                Caption = 'Cancel Approval Request';
                Image = Cancel;
                 Enabled = CanCancelApprovalForRecord OR CanCancelApprovalForFlow;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                begin
                    if Rec.Status = Rec.Status::"Pending Approval" then begin
                        if ApprovalsMgmtExt.CheckTrainingNeedApprovalsWorkflowEnabled(Rec) then
                        ApprovalsMgmtExt.OnCancelTrainingNeedApprovalRequest(Rec);
                    end else
                        Message('You can only cancel approval requests for training needs that are pending approval.');
                end;
            }
             action("&Approvals")
                {
                    ApplicationArea = Basic;
                    Caption = '&Approvals';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        ApprovalsMgmt.OpenApprovalEntriesPage(Rec.RecordId);
                    end;
                }
            action(Approve)
            {
                Applicationarea = all;
                Caption = 'Approve';
                Image = Approve;
                Visible =false;
                //Visible = ApproveVisible;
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
                //Visible = RejectVisible;
                Visible = false;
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
            group(Approval)
            {
                Caption = 'Approval';
                action(ApproveCommittee)
                {
                    ApplicationArea = Basic;
                    Caption = 'Approve';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    ToolTip = 'Approve the requested changes.';
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    begin
                        ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RecordId);
                    end;
                }
                action(RejectCommitteeApproval)
                {
                    ApplicationArea = Basic;
                    Caption = 'Reject';
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    ToolTip = 'Reject the approval request.';
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    begin
                        ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RecordId);
                    end;
                }
                action(Delegate)
                {
                    ApplicationArea = Basic;
                    Caption = 'Delegate';
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedOnly = true;
                    ToolTip = 'Delegate the approval to a substitute approver.';
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    begin
                        ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RecordId);
                    end;
                }
                action(Comment)
                {
                    ApplicationArea = Basic;
                    Caption = 'Comments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedOnly = true;
                    ToolTip = 'View or add comments for the record.';
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
            }
        }
    }
    var
        TrainingManagement: Codeunit "Hr Training Management";
        SendApprovalVisible: Boolean;
        ApproveVisible: Boolean;
        RejectVisible: Boolean;
        ApprovalsMgmtExt: Codeunit "Approvals Mgmt. Ext";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
         OpenApprovalEntriesExistCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        CanCancelApprovalForRecord: Boolean;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;
        QuestionsEditable: Boolean;
        PageEditable: Boolean;
        Shortlisting: Codeunit "Shortlisting Management";
        SubmitVisible: Boolean;
        CEOApprovalVisible: Boolean;
        OpenEditable: Boolean;
        ApprovedVisible: Boolean;
    trigger OnOpenPage()
    begin
        SetControlAppearance()
       // SetControlVisibility();
    end;
    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance();
       // SetControlVisibility();
    end;
    trigger OnAfterGetRecord()
    begin
        SetControlAppearance();
        //SetControlVisibility();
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

     local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        DocumentErrorsMgt: Codeunit "Document Errors Mgt.";
        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
        ApprovalsMgmtExt: Codeunit "Approvals Mgmt. Ext";
    begin
        SetControlVisibility();
        if Rec.Status = Rec.Status::New then
            SendApprovalVisible := true;
          OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RecordId);
        WorkflowWebhookMgt.GetCanRequestAndCanCancel(Rec.RecordId, CanRequestApprovalForFlow, CanCancelApprovalForFlow);
        CanRequestApprovalForFlow := ApprovalsMgmtExt.HasApprovalEntries(Rec.RecordId);
    end;
}

