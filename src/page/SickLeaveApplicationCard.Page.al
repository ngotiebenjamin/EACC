page 52203844 "Sick Leave Application Card"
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
                    Editable = false;
                }
                field("Leave Type Decription"; Rec."Leave Type Decription")
                {
                    Editable = false;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Applicationarea = all;
                }
                field("Days To Go on Leave"; Rec."Days Applied")
                {
                    Applicationarea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    Editable = false;
                }
                field("Total No Of Days"; Rec."Total No Of Days")
                {
                    Editable = false;
                }
                field("Leave balance"; Rec."Leave balance")
                {
                    Applicationarea = all;
                }
                field("Half Day on Start Date"; Rec."Half Day on Start Date")
                {
                    Visible = false;
                }
                field("Half Day on End Date"; Rec."Half Day on End Date")
                {
                    Visible = false;
                }
                field(Holidays; Rec.Holidays)
                {
                    Applicationarea = all;
                }
                field("Weekend Days"; Rec."Weekend Days")
                {
                    Applicationarea = all;
                }
                field(Days; Rec.Days)
                {
                    Visible = false;
                }
                field("Balance After"; Rec."Balance After")
                {
                    Applicationarea = all;
                }
                field("Return Date"; Rec."Return Date")
                {
                    Visible = false;
                }
                field("Reporting Date"; Rec."Reporting Date")
                {
                    Applicationarea = all;
                }
                field(Comments; Rec.Comments)
                {
                    Applicationarea = all;
                }
                field("Appointment Date"; Rec."Appointment Date")
                {
                    Editable = false;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    Visible = false;
                }
                field("E-Mail Address"; Rec."E-Mail Address")
                {
                    Visible = false;
                }
                field(Grade; Rec.Grade)
                {
                    Editable = false;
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
                Visible = false;

                trigger OnAction()
                begin

                    Rec.TestField(Status, Rec.Status::New);
                    Rec.TestField(Posted, false);
                    Rec.TestField(Comments);
                    Rec.TestField("Phone No.");
                    Rec.TestField(Reliever);
                    Rec.TestField("E-Mail Address");
                    LeaveTypes.Reset();
                    LeaveTypes.SetRange("Unlimited Days", true);
                    LeaveTypes.SetRange(Code, Rec."Leave Code");
                    if not LeaveTypes.FindFirst() then begin
                        Rec.TestField("Start Date");
                        Rec.TestField("End Date");
                    end;
                    Rec.TestField("Leave Code");
                    Rec.TestField(Reliever);

                    if not Confirm('Are you sure you want to send leave application for approval?') then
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
                Visible = false;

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
            action(Post)
            {
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = true;

                trigger OnAction()
                begin

                    Rec.TestField(Posted, false);
                    if not Confirm('Are you sure you want to pos sick leave?') then
                        exit;

                    IanSoftFactory.IanPostSickLeaveAfterApproval(Rec);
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
        Rec."Leave Code" := HRLeaveJnlManagement.GetSickLeave();
    end;

    trigger OnOpenPage()
    begin
        IanControlAppearance();
    end;

    var
    HRLeaveJnlManagement: Codeunit "HR Leave Jnl Management";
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
        IanSoftFactory: Codeunit IanSoftFactory;
        IsPageEditable: Boolean;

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

        if IanSoftFactory.IanIsWebServiceUser(UserId) then
            IsPageEditable := true
        else
            IsPageEditable := false;

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(rec.RecordId);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(rec.RecordId);
    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(rec.RecordId);
    end;
}

