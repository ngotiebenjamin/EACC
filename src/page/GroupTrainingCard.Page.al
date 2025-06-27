page 52203583 "Group Training Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Group Training Header";
     PromotedActionCategories = 'New,Process,Reports,Request Approval,Approval';

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Group Training No"; Rec."Group Training No")
                {
                    Applicationarea = all;
                }
                field("Employee No";Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field(Supervisor;Rec.Supervisor)
                {
                    Applicationarea = all;
                }
                field(HRO;Rec.HRO)
                {
                    Applicationarea = all;
                }
                field("Status"; Rec.Status)
                {
                    Applicationarea = all;
                    Caption = 'Status';
                }
                
                field("Target Group"; Rec."Target Group")
                {
                    Applicationarea = all;
                }
                field("Total No of Traininees"; Rec."Total No of Traininees")
                {
                    Visible = false;
                    Applicationarea = all;
                }

                field("Training Type"; Rec."Training Type")
                {
                    Applicationarea = all;
                    Visible = false;
                }
                field("Training Type Name"; Rec."Training Type Name")
                {
                    Applicationarea = all;
                    Visible = false;
                }
                field("Training Source"; Rec."Training Source")
                {
                    Applicationarea = all;
                }
                field("Training Category"; Rec."Training Category")
                {
                    Applicationarea = all;
                }
                field("Training Category Name"; Rec."Training Category Name")
                {
                    Applicationarea = all;
                }
                field("Training Need"; Rec."Training Need")
                {
                    Applicationarea = all;
                }
                field("Training Title"; Rec."Training Title")
                {
                    Applicationarea = all;
                }
                field("Training Objective"; Rec."Training Objective")
                {
                    Applicationarea = all;
                }
                field("Proposed Trainer"; Rec."Proposed Trainer")
                {
                    Applicationarea = all;
                }
                field("Trainer Name"; Rec."Trainer Name")
                {
                    Applicationarea = all;
                }
                field(Sponsorship; Rec.Sponsorship)
                {
                    Applicationarea = all;
                }
                field("Training Mode"; Rec."Training Mode")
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
                field(Institution; Rec.Institution)
                {
                    Applicationarea = all;
                }
                field(Venue; Rec.Venue)
                {
                    Applicationarea = all;
                }
                field("Training Calender"; Rec."Training Calender")
                {
                    Applicationarea = all;
                }
                field("Supervisor Comment";Rec."Supervisor Comment")
                {
                    Applicationarea = all;
                }
                field("HRO Comment";Rec."HR Comment")
                {
                    Applicationarea = all;
                }
            }
            part(TrainingNeedCost; "Training Need Cost")
            {
                Caption = 'Cost breakdown per employee';
                ApplicationArea = all;
                SubPageLink = "Need No." = FIELD("Group Training No");
            }
            part(GroupTrainingSubform; "Group Training Subform")
            {
                ApplicationArea = all;
                SubPageLink = "Group Training No" = FIELD("Group Training No");
            }

        }
         area(factboxes)
        {
            
            part(Attachments; "Document Attachment Factbox")
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                SubPageLink = "Table ID" = CONST(Database::"Group Training Header"),
                "Document Type" = CONST("Training Need"),
                              "No." = FIELD("Group Training No");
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

        area(Navigation)
        {
            action("Traning Cost")
            {
                Applicationarea = all;
                Image = Cost;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Training Need Cost";
                RunPageLink = "Need No." = FIELD("Group Training No");
            }
            action("Import Approved Employees")
            {
                Visible = false;
                Image = Excel;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                //RunObject = XMLport "Import Group Trainings";
            }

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
                       // TrainingManagement.RequestGroupTrainingApproval(Rec);
                       if ApprovalsMgmtExt.CheckGroupTrainingApprovalsWorkflowEnabled(Rec) then
                       ApprovalsMgmtExt.OnSendGroupTrainingForApproval(Rec);
                    end else
                        Message('You can only request approval for new training needs.');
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
                        if ApprovalsMgmtExt.CheckGroupTrainingApprovalsWorkflowEnabled(Rec) then
                        ApprovalsMgmtExt.OnCancelGroupTrainingApprovalRequest(Rec);
                    end else
                        Message('You can only cancel approval requests that are pending approval.');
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
                        TrainingManagement.ApproveGroupTrainingNeed(Rec);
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
                        TrainingManagement.RejectGroupTrainingNeed(Rec."Group Training No");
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
        SetControlAppearance();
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
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RecordId);
        WorkflowWebhookMgt.GetCanRequestAndCanCancel(Rec.RecordId, CanRequestApprovalForFlow, CanCancelApprovalForFlow);
        CanRequestApprovalForFlow := ApprovalsMgmtExt.HasApprovalEntries(Rec.RecordId);
    end;
}

