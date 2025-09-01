page 52203956 "Allowance Request Card"
{
    PageType = Card;
    SourceTable = "Request Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = GeneralTabEditable;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                    Caption = 'Created By Emp No.';
                    Editable = RequestForOtherEditable;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = All;
                    Caption = 'Created By Employee Name';
                    Editable = false;
                }
                field("Payroll Period"; Rec."Payroll Period")
                {
                    ApplicationArea = All;
                    Caption = 'Payroll Period';
                    Editable = GeneralTabEditable;
                    ShowMandatory = true;
                }
                field(Purpose; Rec.Purpose)
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Gross Allowance"; Rec."Gross Allowance")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Total Tax"; Rec."Total Tax")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Net Allowance"; Rec."Net Allowance")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("AHL Amount"; Rec."AHL Amount")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Payroll Type"; Rec."Payroll Type")
                {
                    ApplicationArea = all;
                }
                field("Expected Date of Surrender"; Rec."Expected Date of Surrender")
                {
                    ApplicationArea = All;
                }
                field("Approval Entries"; Rec."Approval Entries")
                {
                    ApplicationArea = All;
                    Editable = false;
                    trigger OnDrillDown()
                    var
                        ApprovalEntry: Record "Approval Entry";
                    begin
                        ApprovalEntry.Reset();
                        ApprovalEntry.SetRange("Document No.", Rec."No.");
                        if ApprovalEntry.FindSet then begin
                            Page.Run(Page::"Track Approvals", ApprovalEntry);
                        end;
                    end;
                }
            }
            group("Pay Details")
            {
                Editable = PayDetailsEditable;
                Visible = PostingDetailsVisible;
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field("Account Type"; Rec."Account Type")
                {
                    ApplicationArea = All;
                    Caption = 'Account Type To Credit';
                    Editable = false;
                }
                field("Paying Bank"; Rec."Paying Bank")
                {
                    ApplicationArea = All;
                    Caption = 'Account To Credit';
                    Editable = true;
                }
                field("Paying Bank Name"; Rec."Paying Bank Name")
                {
                    ApplicationArea = All;
                    Caption = 'Credit Account Name';
                }
                field("Pay Mode"; Rec."Pay Mode")
                {

                    ApplicationArea = All;
                    trigger OnValidate()
                    begin

                        if PaymentMethod.Get(Rec."Pay Mode") then begin
                            if PaymentMethod."Is Check" then
                                ChequeNoVisible := true
                            else
                                ChequeNoVisible := false;
                            if PaymentMethod."Is EFT" then
                                EftNoVisible := true
                            else
                                EftNoVisible := false;
                        end;
                    end;
                }

                group("Cheque Details")
                {

                    Visible = ChequeNoVisible;
                    field("Cheque No"; Rec."Cheque No")
                    {
                        ApplicationArea = All;
                    }
                }
                group("EFT Details")
                {
                    Visible = EftNoVisible;
                    field("EFT No"; Rec."EFT No")
                    {
                        ApplicationArea = all;
                        Visible = EftNoVisible;
                    }
                }
            }
            part(Control12; "Allowance Request Subform")
            {
                ApplicationArea = All;
                UpdatePropagation = Both;
                Editable = ImprestLinesEditable;
                SubPageLink = "Request No" = FIELD("No.");
            }
        }
        area(factboxes)
        {

            part(Attachments; "Document Attachment Factbox")
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                SubPageLink = "Table ID" = CONST(Database::"Request Header"),
                "Document Type" = CONST("Staff-Board Allowance"),
                              "No." = FIELD("No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Send Approval Request")
            {
                ApplicationArea = All;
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

                    RequestLines.Reset;
                    RequestLines.SetRange("Request No", Rec."No.");
                    if RequestLines.FindSet then begin
                        repeat
                            //    RequestLines.TestField("CBS Member Id");
                            RequestLines.TestField("PD Transaction Code");
                            RequestLines.TestField("Account No");
                            RequestLines.TestField(Description);
                            RequestLines.TestField("No Days");
                            RequestLines.TestField(Amount);
                            // RequestLines.TestField("Net Allowance Amount");
                            //RequestLines.TESTFIELD(Description);
                            if GLAccount.Get(RequestLines."Account No") then

                                //RequestLines.TESTFIELD(Unbudgeted,FALSE);
                                RequestLines.TestField(Description);


                        until RequestLines.Next = 0;
                    end;

                    if not Confirm('Are you sure you want to send it for approval?') then
                        exit;

                    // if ApprovalsMgmt.CheckRequestHeaderApprovalsWorkflowEnabled(Rec) then
                    ApprovalsMgmt.OnSendRequestHeaderForApproval(Rec);
                    CurrPage.Close();
                end;
            }
            action("Cancel Approval Request")
            {
                ApplicationArea = All;
                Image = CancelApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = CancelApprovalVisible;

                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::"Pending Approval");
                    if not Confirm('Are you sure you want to cancel approval request?') then
                        exit;

                    // if ApprovalsMgmt.CheckRequestHeaderApprovalsWorkflowEnabled(Rec) then
                    //ApprovalsMgmt.OnCancelRequestHeaderApprovalRequest(Rec);


                    if RequestHeader.Get(Rec."No.") then begin
                        ApprovalEntry.Reset;
                        ApprovalEntry.SetRange("Document No.", RequestHeader."No.");
                        ApprovalEntry.SetRange("Table ID", Database::"Request Header");
                        if ApprovalEntry.FindFirst then begin
                            ApprovalEntry.DeleteAll;
                        end;
                        RequestHeader.Status := RequestHeader.Status::New;
                        RequestHeader.Modify;
                    end;
                    Message('Document No. has been Cancelled Successfully %1', Rec."No.");
                    CurrPage.Close();
                end;
            }
            action(Post)
            {
                ApplicationArea = All;
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                //Visible = PostVisible;
                Visible = false;

                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::Approved);
                    Rec.TestField(Posted, false);
                    Rec.TestField("Payroll Period");
                    Rec.TestField("Posting Date");
                    Rec.TestField("Paying Bank");
                    Rec.TestField("Pay Mode");
                    Rec.TestField("Global Dimension 1 Code");
                    Rec.TestField("Global Dimension 2 Code");
                    /*
                    IF RequestHeader.GET(Rec."No.") THEN
                      BEGIN
                          RequestHeader.CALCFIELDS("Net Allowance");
                          IF RequestHeader."Net Allowance" >"Bank Balance" THEN
                          ERROR('You can not pay more than you have\ Kindly fund %1 Cash book',Rec."Paying Bank Name");
                    END;
                    */
                    if not Confirm('Are you sure you want to post the Allowance?') then
                        exit;

                    Board_StaffAllowanceMgmt.IanOnPostBoard_Staff(Rec);
                    CurrPage.Close();

                end;
            }
            action("Process Payroll")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to process the Allowance?') then
                        exit;

                    Board_StaffAllowanceMgmt.ProcessPayroll(Rec);
                end;
            }
            action(Payslip)
            {
                ApplicationArea = All;
                Caption = 'Payslip';
                Image = Payment;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'View the payslip for the allowance request.';

                trigger OnAction()
                var
                    Emp: Record Employee;
                    PerdayPayslip: Report "Per Day Payslip";
                begin
                    PerdayPayslip.InitPayslip(Rec."Payroll Period");
                    PerdayPayslip.Run();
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
                ApplicationArea = All;
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;
                trigger OnAction()
                begin
                    RequestLines.Reset;
                    RequestLines.SetRange("Request No", Rec."No.");
                    if RequestLines.FindSet then
                        repeat
                            RequestLines.Validate("No Days");
                            RequestLines.Validate("Daily Rate");
                        until RequestLines.Next = 0;

                    Rec.Reset;
                    Rec.SetRange("No.", Rec."No.");
                    REPORT.Run(Report::"Allowance Print Out", true, false, Rec);
                end;
            }
            action("Payment Schedule")
            {
                ApplicationArea = All;
                Image = Payment;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    RequestHeader: Record "Request Header";
                begin
                    RequestHeader.Reset;
                    RequestHeader.SetRange("No.", Rec."No.");
                    REPORT.Run(Report::"Allowance Payment Schedule", true, false, RequestHeader);
                end;
            }
            action("General Journal")
            {
                ApplicationArea = All;
                Image = Payment;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    RequestHeader: Record "Request Header";
                begin
                    RequestHeader.Reset;
                    RequestHeader.SetRange("No.", Rec."No.");
                    REPORT.Run(Report::"Commissioner General Journal", true, false, RequestHeader);
                end;
            }
            action(Summary)
            {
                ApplicationArea = All;
                Image = Payment;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    RequestHeader: Record "Request Header";
                begin
                    RequestHeader.Reset;
                    RequestHeader.SetRange("No.", Rec."No.");
                    REPORT.Run(Report::"Allowance Summary", true, false, RequestHeader);
                end;
            }
            action(Reopen)
            {
                ApplicationArea = All;
                Caption = 'Reopen';
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Reopen the approval to a substitute approver.';
                Visible = PostVisible;


                trigger OnAction()
                var
                    ApprovalEntry: Record "Approval Entry";
                    RequestHeader: Record "Request Header";
                begin
                    Rec.TestField(Status, Rec.Status::Approved);
                    Rec.TestField(Posted, false);
                    if not Confirm('Are you sure you want to Reopen the document?') then
                        exit;
                    if RequestHeader.GET(Rec."No.") then begin
                        ApprovalEntry.Reset();
                        ApprovalEntry.SetRange("Document No.", RequestHeader."No.");
                        ApprovalEntry.SetRange("Table ID", Database::"Request Header");
                        If ApprovalEntry.FindFirst() then
                            ApprovalEntry.DeleteAll();
                        RequestHeader.Status := RequestHeader.Status::New;
                        RequestHeader.Modify();
                    end;

                    CurrPage.Close();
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

        Rec."Request For" := Rec."Request For"::Self;

        Rec."Request Type" := Rec."Request Type"::"Staff_Board Allowance";
    end;

    trigger OnOpenPage()
    begin
        IanControlAppearance;
        SetControlAppearance;
    end;

    var
        Text0001: Label 'Self,Other';
        ApprovalsMgmt: Codeunit "Approvals Mgmt. Ext";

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
        Board_StaffAllowanceMgmt: Codeunit "Board_Staff Allowance Mgmt";
        RequestHeader: Record "Request Header";
        ApprovalEntry: Record "Approval Entry";
        AttachmentDocumentType: Enum "Attachment Document Type";

    local procedure IanControlAppearance()
    begin
        if Rec.Status in [Rec.Status::Approved] then begin
            ApprovedEditable := false;
            PostingDetailsVisible := true;
        end else begin
            PostingDetailsVisible := false;
            ApprovedEditable := true;
        end;

        if Rec.Status in [Rec.Status::New] then
            SendApprovalVisible := true
        else
            SendApprovalVisible := false;

        if Rec.Status in [Rec.Status::"Pending Approval"] then begin
            ApprovedEditable := false;
            PostingDetailsVisible := false;
            CancelApprovalVisible := true;
        end else begin
            CancelApprovalVisible := false;
        end;

        if Rec."Request For" in [Rec."Request For"::Other] then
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


        if PaymentMethod.Get(Rec."Pay Mode") then begin
            if PaymentMethod."Is Check" then
                ChequeNoVisible := true
            else
                ChequeNoVisible := false;
            if PaymentMethod."Is EFT" then
                EftNoVisible := true
            else
                EftNoVisible := false;
        end;

        if Rec.Posted then
            PayDetailsEditable := false
        else
            PayDetailsEditable := true;

        if (Rec.Posted) and (not Rec."To Recover From Payroll") and (not Rec.Surrendered) and (not Rec."Transfered To Payroll") then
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
    end;
}

