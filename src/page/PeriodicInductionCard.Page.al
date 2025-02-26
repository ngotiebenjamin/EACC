page 52203775 "Periodic Induction Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Employee Induction Header";


    layout
    {
        area(content)
        {
            group(General)
            {
                field(No; Rec.No)
                {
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
                field("Global Dimension 3 Code"; Rec."Global Dimension 3 Code")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("CEO Comments"; Rec."CEO Comments")
                {
                    Visible = false;
                }
                field("HOO  Comments"; Rec."HOO  Comments")
                {
                    Visible = false;
                }
                field("HOF Comments"; Rec."HOF Comments")
                {
                    Visible = false;
                }
                field("Action Section"; Rec."Action Section")
                {
                    Applicationarea = all;
                }
                field("Action ID"; Rec."Action ID")
                {
                    Applicationarea = all;
                }
                field("Hr Overrall Comments"; Rec."Hr Overrall Comments")
                {
                    Applicationarea = all;
                }
                field("Overall Status"; Rec."Overall Status")
                {
                    Applicationarea = all;
                }
                field("CEO Emp No"; Rec."CEO Emp No")
                {
                    Applicationarea = all;
                }
                field("HFO Emp No"; Rec."HFO Emp No")
                {
                    Applicationarea = all;
                }
                field("HOO Emp No"; Rec."HOO Emp No")
                {
                    Applicationarea = all;
                }
                field("Employee Overall Comment"; Rec."Employee Overall Comment")
                {
                    Applicationarea = all;
                }
            }
            part(Control10; "Employee Induction Overall Pe")
            {
                ApplicationArea = all;
                SubPageLink = "Induction No" = FIELD(No);
            }
            part(Control24; "Employee Induction Questions")
            {
                ApplicationArea = all;
                SubPageLink = "Induction No" = FIELD(No);
            }
        }
    }

    actions
    {
        area(Navigation)
        {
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
            action("Send To Next Section")
            {
                Image = SendTo;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Send to ' + Format(HrAppraisalManagement.IanFindNextSection(Rec.No))) then
                        exit;

                    // TESTFIELD("Approval Status","Approval Status"::Approved);
                    // TESTFIELD(Status,Status::Inductee);
                    HrAppraisalManagement.IanSendInductionToNextSection(Rec.No, '');
                    Message('successfully sent');
                    CurrPage.Close;
                end;
            }
            action("Send For Approval")
            {
                Image = SendTo;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Send to ' + Format(HrAppraisalManagement.IanFindNextSection(Rec.No))) then
                        exit;

                    // TESTFIELD(Status,Status::Inductee);
                    HrAppraisalManagement.IanSendInductionForApproval(Rec.No, '');
                    Message('successfully sent to %', Rec."Action Name");
                    CurrPage.Close;
                end;
            }
            action("Approve Induction")
            {
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to approve induction ' + Format(rec.No)) then
                        exit;

                    rec.TestField(Status, rec.Status::Inductor);
                    rec.TestField("Approval Status", "Approval Status"::" ");
                    HrAppraisalManagement.IanApproveInduction(rec.No, '');
                    Message('successfully approved');
                    CurrPage.Close;
                end;
            }
            action("Reject Induction")
            {
                Image = Reject;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Send to ' + Format(HrAppraisalManagement.IanFindNextSection(rec.No))) then
                        exit;

                    rec.TestField(Status, rec.Status::Inductor);
                    rec.TestField("Approval Status", "Approval Status"::" ");
                    HrAppraisalManagement.IanRejectInduction(rec.No, '', '');
                    Message('successfully rejected');
                    CurrPage.Close;
                end;
            }
            action("Approval Status")
            {
                Image = Status;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Induction Clearance Section";
                RunPageLink = "Induction No" = FIELD(No);
            }
            action("Rejection Comments")
            {
                Image = Comment;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Induction Rejection Comments";
                RunPageLink = "Induction No" = FIELD(No);
            }
            action("Send To Quiz Section")
            {
                Image = SendTo;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Send to quiz section?') then
                        exit;

                    HrAppraisalManagement.IanGenerateInductionQuestions(Rec.No, '');
                    Message('successfully sent');
                    CurrPage.Close;
                end;
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.Nature := Rec.Nature::Individual;
    end;

    var
        IanControlCancelApprovalActionVisibility: Boolean;
        IanControlSendApprovalActionVisibility: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        IanSoftFactory: Codeunit IanSoftFactory;
        IsPageEditable: Boolean;
        ApprovalEntry: Record "Approval Entry";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        ApprovalLevelEditable: Boolean;
        HrAppraisalManagement: Codeunit "Hr Induction Management";

    local procedure IanControlAppearance()
    begin
        ApprovalLevelEditable := true;
        IanControlCancelApprovalActionVisibility := false;
        IanControlSendApprovalActionVisibility := false;
        if not (Rec.Status in [Rec.Status::Inductee]) then begin
            ApprovalLevelEditable := false;
            IanControlSendApprovalActionVisibility := false;
        end;

        if Rec.Status in [Rec.Status::Inductee] then begin
            IanControlSendApprovalActionVisibility := true;
            IanControlCancelApprovalActionVisibility := false;
        end;

        if Rec.Status in [Rec.Status::Inductor] then begin
            IanControlSendApprovalActionVisibility := false;
            IanControlCancelApprovalActionVisibility := true;
        end;

        if IanSoftFactory.IanIsWebServiceUser(UserId) then
            IsPageEditable := true
        else
            IsPageEditable := false;
    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
    begin
    end;
}

