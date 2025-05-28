page 52203836 "Shortlisting Committee Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "ShortListing Committee";
    PromotedActionCategories = 'New,Process,Reports,Request Approval,Approval';

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = OpenEditable;
                field(No; Rec.No)
                {
                    Applicationarea = all;
                }
                field("Requisition No"; Rec."Requisition No")
                {
                    Applicationarea = all;
                }
                field("Job Code"; Rec."Job Code")
                {
                    Applicationarea = all;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Applicationarea = all;
                }
                field("Requisition Purpose"; Rec."Requisition Purpose")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Pass Mark"; Rec."Pass Mark")
                {
                    Applicationarea = all;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Applicationarea = all;
                }
                field("ShortList Period"; Rec."ShortList Period")
                {
                    Applicationarea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    Applicationarea = all;
                }
                field("Approval Status";Rec."Approval Status")
                {
                    Editable = false;
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the approval status of the record.';
                    Caption = 'Approval Status';
                }
                field("No. of Members";Rec."No. of Members")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the number of members in the shortlisting committee.';
                }
                field(Treshold;Rec.Treshold)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the treshold for the shortlisting committee.';
                }
            }
            part(Control8; "Shortlisting Committee Members")
            {
                ApplicationArea = all;
                Editable = OpenEditable;
                SubPageLink = "ShortList No" = FIELD(No);
            }
            part(Control9; "Shortlisting Criteria")
            {
                ApplicationArea = all;
                SubPageLink ="Shortlist No." = FIELD(No);
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Generate Entries")
            {
                Image = CreateInteraction;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to generate entries') then
                        exit;

                    JobAplicationManagement.IanGenerateShortListEntry(Rec);
                end;
            }
            action(Close)
            {
                Image = Close;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to close the shortlisting process?') then
                        exit;
                    JobAplicationManagement.IanCloseShortlistProcess(Rec);
                end;
            }
            action(Reopen)
            {
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to reopen the shortlisting process?') then
                        exit;
                end;
            }
            action("Shortlisting Report")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Shortlisting Report';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ShortlistingCommittee: Record "ShortListing Committee";
                begin
                    ShortlistingCommittee.Reset();
                    ShortlistingCommittee.SetRange("No", Rec."No");
                    Report.Run(Report::"Shortlisting Report",true,true, ShortlistingCommittee);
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
                        Rec.TestField("Approval Status", Rec."Approval Status"::New);
                        IF ApprovalsMgmtExt.CheckShortlistingCommitteeApprovalsWorkflowEnabled(Rec) THEN
                            ApprovalsMgmtExt.OnSendShortlistingCommitteeForApproval(Rec)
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
                        Rec.TestField("Approval Status", Rec."Approval Status"::"Pending Approval");//"Approval Status" must be open.
                        VarVariant := Rec;
                        Rec.TestField("Approval Status", Rec."Approval Status"::"Pending Approval");
                        if ApprovalsMgmtExt.CheckShortlistingCommitteeApprovalsWorkflowEnabled(Rec) then
                            ApprovalsMgmtExt.OnCancelShortlistingCommitteeApprovalRequest(Rec);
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

    var
        JobAplicationManagement: Codeunit "Job Application Management";
        var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExistCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        CanCancelApprovalForRecord: Boolean;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;
        OpenEditable: Boolean;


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
        if Rec."Approval Status" <> Rec."Approval Status"::New then begin
            OpenEditable := false;
        end;
       // OpenEditable := true;
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RecordId);
        WorkflowWebhookMgt.GetCanRequestAndCanCancel(Rec.RecordId, CanRequestApprovalForFlow, CanCancelApprovalForFlow);
        CanRequestApprovalForFlow := ApprovalsMgmtExt.HasApprovalEntries(Rec.RecordId);
    end;
}

