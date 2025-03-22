page 52203809 "Salary Advance Card"
{
    DeleteAllowed = true;
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Request Header";


    layout
    {
        area(content)
        {
            group(General)
            {
               // Editable = IsPageEditable;
                field("No."; Rec."No.")
                {
                    Editable = false;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Editable = false;
                }
                field("Purpose Code"; Rec."Purpose Code")
                {
                    Editable = true;
                }
                field("Employee Balance"; Rec."Employee Balance")
                {
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Applicationarea = all;
                }
                field("Loan Type"; Rec."Loan Type")
                {
                    Applicationarea = all;
                }
                field("Repayment Period"; Rec."Repayment Period")
                {
                    Applicationarea = all;
                }
                field(Instalments; Rec.Instalments)
                {
                    Applicationarea = all;
                }
                field("Basic Pay"; Rec."Basic Pay")
                {
                    Applicationarea = all;
                }
                field("1/3 of Basic"; Rec."1/3 of Basic")
                {
                    Applicationarea = all;
                }
                field("Current Net Pay"; Rec."Current Net Pay")
                {
                    Applicationarea = all;
                }
                field("Take Home"; Rec."Take Home")
                {
                    Applicationarea = all;
                }
                field("Amount Requested"; Rec."Amount Requested")
                {
                    Applicationarea = all;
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
            part(Attachments; "Leave Attachements")
            {
                Caption = 'Attachments';
                SubPageLink = "Document No" = FIELD("No.");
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
                Visible = SendApprovalVisible;

                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::New);
                    Rec.TestField(Purpose);
                    Rec.TestField("Global Dimension 1 Code");
                    Rec.TestField("Global Dimension 2 Code");
                    if not Confirm('Are you sure you want to send it for approval?') then
                        exit;

                    Rec.CalcFields("Imprest Amount");



                    if ApprovalsMgmtCust.CheckRequestHeaderApprovalsWorkflowEnabled(Rec) then begin
                        ApprovalsMgmtCust.OnSendRequestHeaderForApproval(Rec);
                    end;
                    CurrPage.Close();
                end;
            }
            action("Cancel Approval Request")
            {
                Image = CancelApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = CancelApprovalVisible;

                trigger OnAction()
                begin
                    Rec.TestField(Status, rec.Status::"Pending Approval");
                    if not Confirm('Are you sure you want to cancel approval request?') then
                        exit;

                    if ApprovalsMgmtCust.CheckRequestHeaderApprovalsWorkflowEnabled(Rec) then
                        ApprovalsMgmtCust.OnCancelRequestHeaderApprovalRequest(Rec);
                    CurrPage.Close();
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
            action(Print)
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.Reset();
                    Rec.SetRange("No.", Rec."No.");
                    REPORT.Run(Report::"Salary Advance Print Out", true, false, Rec);
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IanControlAppearance;
    end;

    trigger OnAfterGetRecord()
    begin
        IanControlAppearance;
        SetControlAppearance;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin


        rec."Request For" := Rec."Request For"::Self;
        rec.Validate("Request Type", Rec."Request Type"::"Salary Advance");
    end;

    trigger OnOpenPage()
    begin
        IanControlAppearance;
        SetControlAppearance;
    end;

    var
        Text0001: Label 'Self,Other';
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";

        ApprovalsMgmtCust: Codeunit "Approvals Mgmt. Ext";
        PostingDetailsVisible: Boolean;
        ApprovedEditable: Boolean;
        RequestForOtherEditable: Boolean;
        IanSoftFactory: Codeunit IanSoftFactory;
        RequestLines: Record "Request Lines";
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        GLAccount: Record "G/L Account";
        Employee: Record Employee;
        PostVisible: Boolean;
        SendApprovalVisible: Boolean;
        CancelApprovalVisible: Boolean;
        MarkForPayroll: Boolean;
        GeneralTabEditable: Boolean;
        ImprestLinesEditable: Boolean;
        ChequeNoVisible: Boolean;
        EftNoVisible: Boolean;
        PaymentMethod: Record "Payment Method";
        PayDetailsEditable: Boolean;
        HRSetup: Record "Human Resources Setup";
        IsPageEditable: Boolean;

    local procedure IanControlAppearance()
    begin
        if rec.Status in [rec.Status::Approved] then begin
            ApprovedEditable := false;
            PostingDetailsVisible := true;
        end else begin
            PostingDetailsVisible := false;
            ApprovedEditable := true;
        end;

        if rec.Status in [rec.Status::New] then
            SendApprovalVisible := true
        else
            SendApprovalVisible := false;

        if rec.Status in [rec.Status::"Pending Approval"] then begin
            ApprovedEditable := false;
            PostingDetailsVisible := false;
            CancelApprovalVisible := true;
        end else begin
            CancelApprovalVisible := false;
        end;

        if rec."Request For" in [rec."Request For"::Other] then
            RequestForOtherEditable := true
        else
            RequestForOtherEditable := false;

        if Rec.Status in [Rec.Status::New] then begin
            GeneralTabEditable := true;
            ImprestLinesEditable := true;
        end else begin
            GeneralTabEditable := false;
            ImprestLinesEditable := false;
        end;


        if (Rec.Status in [Rec.Status::Approved]) and (not Rec.Posted) then begin
            PostVisible := true
        end else
            PostVisible := false;

        if rec.Posted then
            PayDetailsEditable := false
        else
            PayDetailsEditable := true;

        if (rec.Posted) and (not rec."To Recover From Payroll") and (not rec.Surrendered) and (not rec."Transfered To Payroll") then
            MarkForPayroll := true
        else
            MarkForPayroll := false;
    end;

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

