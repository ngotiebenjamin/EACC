page 52203927 "Car Loan Card"
{
    ApplicationArea = All;
    Caption = 'Car Loan Card';
    PageType = Card;
    SourceTable = "Request Header";
    
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                 field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Employee Name field.', Comment = '%';
                }
                field("Employee No."; Rec."Employee No.")
                {
                    ToolTip = 'Specifies the value of the Employee No. field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Loan Product";Rec."Loan Product")
                {
                    ToolTip = 'Specifies the value of the Loan Product field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Rate Type";Rec."Rate Type")
                {
                    ToolTip = 'Specifies the value of the Rate Type field.', Comment = '%';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Interest Rate";Rec."Interest Rate")
                {
                    ToolTip = 'Specifies the value of the Interest Rate field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Amount Requested"; Rec."Amount Requested")
                {
                    ToolTip = 'Specifies the value of the Amount Requested field.', Comment = '%';
                    ApplicationArea = All;
                }
            }
             part(RepaymentSchedule; "Repayment Schedule")
            {
                ApplicationArea = All;
                Caption = 'Repayment Schedule';
                SubPageLink = "Request No." =field("No.");
                UpdatePropagation=Both;
            }
        }
    }
    actions{
        area(Processing)
        {
         
                action("Calculate Loan")
                {
                    ApplicationArea = All;
                    Caption = 'Calculate Repayment';
                    Image = Calculate;
                    Promoted = true;
                    PromotedCategory =Process;
                    trigger OnAction()
                    var
                        BenefitMgmt: Codeunit "Employee Benefits Management";
                    begin
                        BenefitMgmt.GenerateRepaymentSchedule(Rec);
                    end;
                }
            
              group("Request Approval")
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Send A&pproval Request';
                    Enabled = NOT OpenApprovalEntriesExist AND CanRequestApprovalForFlow;
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    ToolTip = 'Request approval of the document.';

                    trigger OnAction()
                    var
                        ApprovalsMgmtExt: Codeunit "Approvals Mgmt. Ext";
                        VarVariant: Variant;
                    begin
                        VarVariant := Rec;
                        Rec.TestField(Status, Rec.Status::New);
                        IF ApprovalsMgmtExt.CheckRequestHeaderApprovalsWorkflowEnabled(Rec) THEN
                            ApprovalsMgmtExt.OnSendRequestHeaderForApproval(Rec)
                    end;
                }
                action(CancelApprovalRequest)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Cancel Approval Re&quest';
                    Enabled = CanCancelApprovalForRecord OR CanCancelApprovalForFlow;
                    Image = CancelApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category4;
                    ToolTip = 'Cancel the approval request.';

                    trigger OnAction()
                    var
                        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
                        ApprovalsMgmtExt: Codeunit "Approvals Mgmt. Ext";
                        VarVariant: Variant;
                    begin
                        Rec.TestField(Status, Rec.Status::"Pending Approval");//Status must be open.
                        VarVariant := Rec;
                        Rec.TestField(Status, Rec.Status::"Pending Approval");
                        if ApprovalsMgmtExt.CheckRequestHeaderApprovalsWorkflowEnabled(Rec) then
                            ApprovalsMgmtExt.OnCancelRequestHeaderApprovalRequest(Rec);
                        WorkflowWebhookMgt.FindAndCancel(Rec.RecordId);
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
    trigger OnNewRecord(BelowxRec: Boolean)
    var
        RequestHeader: Record "Request Header";
        begin
            Rec."Request Type" := RequestHeader."Request Type"::"Car Loan";
        end;
         var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExistCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        CanCancelApprovalForRecord: Boolean;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;


    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;
    end;

    trigger OnOpenPage()
    begin
        SetControlAppearance;
    end;

    trigger OnAfterGetRecord()
    begin
        SetControlAppearance;
    end;


    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        DocumentErrorsMgt: Codeunit "Document Errors Mgt.";
        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
        ApprovalsMgmtExt: Codeunit "Approvals Mgmt. Ext";
    begin
        if Rec.Status <> Rec.Status::New then begin
            CurrPage.Editable(false);
        end;
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RecordId);
        WorkflowWebhookMgt.GetCanRequestAndCanCancel(Rec.RecordId, CanRequestApprovalForFlow, CanCancelApprovalForFlow);
        CanRequestApprovalForFlow := ApprovalsMgmtExt.HasApprovalEntries(Rec.RecordId);
    end;
}
