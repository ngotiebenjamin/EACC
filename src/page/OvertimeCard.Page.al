page 52203749 "Overtime Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Employee Overtime Application";

    layout
    {
        area(content)
        {
            group("Employee Details")
            {
                Editable = IsPageEditable;
                field("No."; Rec."No.")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                    Editable = true;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                    Editable = false;
                    HideValue = false;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Hours Worked"; Rec."Hours Worked")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Rejection Comments"; Rec."Rejection Comments")
                {
                    Applicationarea = all;
                }
                field("Approval Entries"; Rec."Approval Entries")
                {
                    Applicationarea = all;
                }
            }
            part(Control8; "Overtime Subform")
            {
                Editable = IsPageEditable;
                ApplicationArea = all;
                SubPageLink = "Application No" = FIELD("No."),
                              "Employee No" = FIELD("Employee No");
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

                trigger OnAction()
                begin
                    HumanResourcesSetup.Get;
                    Rec.CalcFields("Hours Worked");
                    if Rec."Hours Worked" > HumanResourcesSetup."Maximum Overtime Hours" then
                        Error('You cannot apply more than %1 Hours', HumanResourcesSetup."Maximum Overtime Hours");
                    Rec.TestField(Status, Rec.Status::Open);
                    if not Confirm('Are you sure you want to send overtime application for approval?') then
                        exit;

                    if ApprovalsMgmtCust.CheckOvertimeApplicationApprovalsWorkflowEnabled(Rec) then
                        ApprovalsMgmtCust.OnSendOvertimeApplicationForApproval(Rec);
                end;
            }
            action("Cancel Approval Request")
            {
                Image = CancelApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::"Pending Approval");
                    if not Confirm('Are you sure you want to send overtime application for approval?') then
                        exit;

                    if ApprovalsMgmtCust.CheckOvertimeApplicationApprovalsWorkflowEnabled(Rec) then
                        ApprovalsMgmtCust.OnCancelOvertimeApplicationApprovalRequest(Rec);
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
            action("Print Out")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.Reset();
                    Rec.SetRange("No.", Rec."No.");
                    if Rec.FindFirst() then
                        REPORT.Run(Report::"Overtime Summary Template", true, false, Rec);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        SetControlAppearance();
    end;

    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        ApprovalsMgmtCust: Codeunit "Approvals Mgmt. Ext";
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        HumanResourcesSetup: Record "Human Resources Setup";
        IsPageEditable: Boolean;
        IanSoftFactory: Codeunit IanSoftFactory;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
        if IanSoftFactory.IanIsWebServiceUser(UserId) then
            IsPageEditable := true
        else
            IsPageEditable := false;
    end;
}

