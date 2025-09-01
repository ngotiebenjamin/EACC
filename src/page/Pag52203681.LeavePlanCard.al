page 52203681 "Leave Plan Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Leave Plan";


    layout
    {
        area(content)
        {
            group(General)
            {
                field("Plan No."; Rec."Plan No.")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    Applicationarea = all;
                    Editable = true;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Global Dimension 1 Name"; Rec."Global Dimension 1 Name")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Global Dimension 2 Name"; Rec."Global Dimension 2 Name")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Leave Calender Code"; Rec."Leave Calender Code")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Leave Calendar Description"; Rec."Leave Calendar Description")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Leave Calendar Start Date"; Rec."Leave Calendar Start Date")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Leave Calendar End Date"; Rec."Leave Calendar End Date")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Approval Entries"; Rec."Approval Entries")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
            }
            part(Leave_Plan_Subform; "Leave Plan Subform")
            {
                Editable = GlobalEditable;
                ApplicationArea = all;
                SubPageLink = "Plan No." = FIELD("Plan No."),
                              "Employee Code." = FIELD("Employee No.");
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
                    Rec.TestField(Status, Rec.Status::Open);
                    if not Confirm('Are you sure you want to send Leave plan ' + Format(Rec."Plan No.") + ' for approval?') then
                        exit;

                    if ApprovalsMgmtCust.CheckLeavePlanApprovalsWorkflowEnabled(Rec) then
                        ApprovalsMgmtCust.OnSendLeavePlanForApproval(Rec);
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
                    if not Confirm('Are you sure you want to send Leave plan ' + Format(Rec."Plan No.") + ' for approval?') then
                        exit;

                    if ApprovalsMgmtCust.CheckLeavePlanApprovalsWorkflowEnabled(Rec) then
                        ApprovalsMgmtCust.OnCancelLeavePlanApprovalRequest(Rec);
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

            action(ReOpen)
            {
                ApplicationArea = All;
                Caption = 'Re-Open';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                ToolTip = 'Reopen the requested changes.';
                //Visible = OpenApprovalEntriesExistForCurrUser;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    ApprovalEntry: Record "Approval Entry";
                    LeavePlan: Record "Leave Plan";
                begin
                    if not Confirm('Are you sure you want to Reopen the document?') then
                        exit;
                    LeavePlan.Reset();
                    LeavePlan.SetRange("Plan No.", Rec."Plan No.");
                    if LeavePlan.FindFirst() then begin
                        LeavePlan.Status := LeavePlan.Status::Open;
                        if LeavePlan.Modify() then begin
                            ApprovalEntry.Reset();
                            ApprovalEntry.SetRange("Document No.", LeavePlan."Plan No.");
                            if ApprovalEntry.FindSet() then
                                ApprovalEntry.DeleteAll();
                        end;
                    end;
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

        }
    }

    trigger OnOpenPage()
    begin
        SetControlAppearance;
    end;

    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        ApprovalsMgmtCust: Codeunit "Approvals Mgmt. Ext";
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        GlobalEditable: Boolean;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
        if (Rec.Status in [Rec.Status::Approved]) and (not IanDetermineIfHod(Rec."Global Dimension 1 Code")) then
            GlobalEditable := false
        else
            GlobalEditable := true;
    end;

    local procedure IanDetermineIfHod(DepartmentCode: Code[50]): Boolean
    var
        UserSetup: Record "User Setup";
        Employee: Record Employee;
    begin
        if UserSetup.Get(UserId) then begin
            if UserSetup."Head of Department" = DepartmentCode then
                exit(true)
            else
                exit(false);
        end else
            exit(false);
    end;
}

