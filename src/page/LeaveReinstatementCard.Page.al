page 52203689 "Leave Reinstatement Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "leave Application";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = ApprovalLevelEditable;
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("<Global Dimension 1 Code>"; Rec."Global Dimension 1 Code")
                {
                    Caption = 'Global Dimension 1 Code';
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Editable = false;
                }
                field("Application No"; Rec."Application No")
                {
                    Applicationarea = all;
                }
                field("Application Date"; Rec."Application Date")
                {
                    Editable = false;
                }
                field("User ID"; Rec."User ID")
                {
                    Editable = false;
                }
                field("Leave Code"; Rec."Leave Code")
                {
                    Applicationarea = all;
                }
                field("Leave Type Decription"; Rec."Leave Type Decription")
                {
                    Editable = false;
                }
                field("Calender of Interest"; Rec."Calender of Interest")
                {
                    Applicationarea = all;
                }
                field("Days Droped"; Rec."Days Droped")
                {
                    Applicationarea = all;
                }
                field("Leave Balance Then"; Rec."Leave Balance Then")
                {
                    Applicationarea = all;
                }
                field("Days to Reinstatement"; Rec."Days to Reinstatement")
                {
                    Applicationarea = all;
                }
                field("Justify Reinstatement"; Rec."Justify Reinstatement")
                {
                    Applicationarea = all;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    Applicationarea = all;
                }
                field("E-Mail Address"; Rec."E-Mail Address")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Approval Entries"; Rec."Approval Entries")
                {
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            part(Control30; "Leave Statistics Factbox")
            {
                SubPageLink = "No." = FIELD("Employee No");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Send Approval Request")
            {
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = IanControlSendApprovalActionVisibility;

                trigger OnAction()
                begin

                    Rec.TestField(Status, Rec.Status::New);
                    Rec.TestField(Posted, false);
                    Rec.TestField("Justify Reinstatement");
                    Rec.TestField("Leave Code");
                    Rec.TestField("Days to Reinstatement");

                    if not Confirm('Are you sure you want to send leave reinstatement for approval?') then
                        exit;

                    if ApprovalsMgmtCust.CheckLeaveAppApprovalsWorkflowEnabled(Rec) then
                        ApprovalsMgmtCust.OnSendLeaveAppForApproval(Rec);
                end;
            }
            action("Cancel Approval Request")
            {
                Image = CancelApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = IanControlCancelApprovalActionVisibility;

                trigger OnAction()
                begin

                    Rec.TestField(Status, Rec.Status::"Pending Approval");
                    Rec.TestField(Posted, false);

                    if not Confirm('Are you sure you want to cancel Approval request?') then
                        exit;

                    if ApprovalsMgmtCust.CheckLeaveAppApprovalsWorkflowEnabled(Rec) then
                        ApprovalsMgmtCust.OnCancelLeaveAppApprovalRequest(Rec);
                end;
            }
            action(Approve)
            {
                ApplicationArea = All;
                Caption = 'Approve';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                ToolTip = 'Approve the requested changes.';
                Visible = OpenApprovalEntriesExistForCurrUser;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    if not Confirm('Are you sure you want to Approve the document?') then
                        exit;
                    ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RecordId);
                    CurrPage.Close();
                end;
            }
            action(Reject)
            {
                ApplicationArea = All;
                Caption = 'Reject';
                Image = Reject;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                ToolTip = 'Reject the approval request.';
                Visible = OpenApprovalEntriesExistForCurrUser;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    if not Confirm('Are you sure you want to Reject the document?') then
                        exit;
                    ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RecordId);
                    CurrPage.Close;
                end;
            }
            action(Delegate)
            {
                ApplicationArea = All;
                Caption = 'Delegate';
                Image = Delegate;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'Delegate the approval to a substitute approver.';
                Visible = OpenApprovalEntriesExistForCurrUser;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    if not Confirm('Are you sure you want to Approve the document?') then
                        exit;
                    ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RecordId);
                    CurrPage.Close();
                end;
            }
            action(Comment)
            {
                ApplicationArea = All;
                Caption = 'Comments';
                Image = ViewComments;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'View or add comments for the record.';
                Visible = OpenApprovalEntriesExistForCurrUser;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    ApprovalsMgmt.GetApprovalComment(Rec);
                end;
            }
            action(Attachments)
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                Image = Attach;
                Promoted = true;
                PromotedCategory = Category9;
                ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';

                trigger OnAction()
                var
                    DocumentAttachmentDetails: Page "Document Attachment Details";
                    RecRef: RecordRef;
                begin
                    RecRef.GetTable(Rec);
                    DocumentAttachmentDetails.OpenForRecRef(RecRef);
                    DocumentAttachmentDetails.RunModal;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        IanControlAppearance();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Nature of Application" := Rec."Nature of Application"::"Leave Reinstatement";
    end;

    trigger OnOpenPage()
    begin
        IanControlAppearance();
    end;

    var
        Employee: Record Employee;
        DocumentType: Option " ","Purchase Requisition","Transfer Order",Imprest,Surrender,"Fleet Request","Payment Voucher","Bank Transfer",SAF,"Service Order",GRV,GIV,Appraisal,Leave,Safari,"Store Requisition",Claim,GRN;
        LeaveTypes: Record "Leave Types";
        LeaveEntries: Record "Leave Ledger Entries";
        LineNO: Integer;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";

        ApprovalsMgmtCust: Codeunit "Approvals Mgmt. Ext";
        ApprovalLevelEditable: Boolean;
        IanControlCancelApprovalActionVisibility: Boolean;
        IanControlSendApprovalActionVisibility: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;

    local procedure IanControlAppearance()
    begin
        ApprovalLevelEditable := true;
        IanControlCancelApprovalActionVisibility := false;
        IanControlSendApprovalActionVisibility := false;
        if not (Rec.Status in [Rec.Status::New]) then begin
            ApprovalLevelEditable := false;
            IanControlSendApprovalActionVisibility := false;
        end;

        if Rec.Status in [Rec.Status::New] then begin
            IanControlSendApprovalActionVisibility := true;
            IanControlCancelApprovalActionVisibility := false;
        end;

        if Rec.Status in [Rec.Status::"Pending Approval"] then begin
            IanControlSendApprovalActionVisibility := false;
            IanControlCancelApprovalActionVisibility := true;
        end;

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RecordId);
    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;
}

